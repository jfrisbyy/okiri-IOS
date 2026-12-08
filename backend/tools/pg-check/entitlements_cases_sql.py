#!/usr/bin/env python3
"""MZ-1: turn the shared entitlement fixture into SQL for the pg-check (run_entitlements_check.sh).

    python3 entitlements_cases_sql.py <cases_v1.json>  > cases.sql

Every case becomes one user with its grants and subscriptions, then `recompute_user_entitlement` and an assertion on
the derived row (tier, plan, status, source, expires_at). The whole file runs in ONE transaction, so `now()` is fixed:
every fixture timestamp is shifted by (now() - the fixture's `now`), which makes the SQL see exactly the moment the
pure TS derivation sees. Test scaffolding only; never applied to a project.
"""
import json
import sys
import uuid


def lit(value):
    if value is None:
        return "null"
    if isinstance(value, bool):
        return "true" if value else "false"
    return "'" + str(value).replace("'", "''") + "'"


def ts(value):
    return "null" if value is None else f"({lit(value)}::timestamptz + (select d from pg_temp.shift))"


def main(path):
    doc = json.load(open(path, encoding="utf-8"))
    out = ["begin;",
           f"create temp table shift as select now() - {lit(doc['now'])}::timestamptz as d;",
           "delete from public.store_storefront_groups;"]
    for sf in doc.get("liteStorefronts", []):
        out.append(f"insert into public.store_storefront_groups (storefront, grp) values ({lit(sf)}, 'C');")
    for i, case in enumerate(doc["cases"]):
        user = str(uuid.uuid5(uuid.NAMESPACE_URL, f"okiri-entitlements-case-{i}"))
        out.append(f"-- {case['name']}")
        out.append(f"insert into auth.users (id) values ({lit(user)});")
        for g in case["grants"]:
            out.append(
                "insert into public.entitlement_grants (user_id, kind, plan, starts_at, ends_at) values "
                f"({lit(user)}, {lit(g['kind'])}, {lit(g['plan'])}, {ts(g['starts_at'])}, {ts(g['ends_at'])});")
        for s in case["subscriptions"]:
            out.append(
                "insert into public.store_subscriptions (original_transaction_id, user_id, product_id, environment, "
                "storefront, expires_at, grace_expires_at, auto_renew, in_billing_retry, in_intro_offer, revoked_at, "
                "last_signed_at) values "
                f"({lit(user + '-' + s['original_transaction_id'])}, {lit(user)}, {lit(s['product_id'])}, 'Sandbox', "
                f"{lit(s['storefront'])}, {ts(s['expires_at'])}, {ts(s['grace_expires_at'])}, {lit(s['auto_renew'])}, "
                f"{lit(s['in_billing_retry'])}, {lit(s['in_intro_offer'])}, {ts(s['revoked_at'])}, "
                f"{ts(s['last_signed_at'])});")
        out.append(f"select public.recompute_user_entitlement({lit(user)});")
        e = case["expect"]
        expected = "|".join([e["tier"], e["plan"], e["status"], e["source"],
                             "null" if e["expires_at"] is None else "set"])
        out.append(
            "select pg_temp.expect(" + lit("case: " + case["name"]) + ", "
            "(select tier || '|' || plan || '|' || status || '|' || source || '|' || "
            "case when expires_at is null then 'null' else 'set' end "
            f"from public.user_entitlements where user_id = {lit(user)}), {lit(expected)});")
        if e["expires_at"] is not None:
            out.append(
                "select pg_temp.expect(" + lit("case expiry: " + case["name"]) + ", "
                f"(select (expires_at = {ts(e['expires_at'])})::text from public.user_entitlements "
                f"where user_id = {lit(user)}), 'true');")
    out.append(f"select pg_temp.expect('every fixture case ran', {len(doc['cases'])}::text, {lit(str(len(doc['cases'])))});")
    out.append("commit;")
    print("\n".join(out))


if __name__ == "__main__":
    main(sys.argv[1])
