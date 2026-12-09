#!/usr/bin/env python3
"""Drive a classroom route with synthetic actors on a loopback HTTP service."""

import argparse
import concurrent.futures
import json
import os
import urllib.error
import urllib.parse
import urllib.request


class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *args, **kwargs):
        return None


def matches(actual, expected):
    """Objects match selected fields, arrays match order and length."""
    if isinstance(expected, dict):
        return isinstance(actual, dict) and all(
            key in actual and matches(actual[key], value)
            for key, value in expected.items()
        )
    if isinstance(expected, list):
        return isinstance(actual, list) and len(actual) == len(expected) and all(
            matches(left, right) for left, right in zip(actual, expected)
        )
    return type(actual) is type(expected) and actual == expected


def resolve(value, responses):
    if isinstance(value, dict):
        if set(value) == {"from"}:
            step, *path = value["from"]
            result = responses[step]
            for key in path:
                result = result[key]
            return result
        return {key: resolve(item, responses) for key, item in value.items()}
    if isinstance(value, list):
        return [resolve(item, responses) for item in value]
    return value


def call(endpoint, case, responses):
    name = case["name"]
    headers = {"Content-Type": "application/json"}
    actor = case.get("actor")
    if actor:
        token = os.environ.get(f"OKIRI_CLASSROOM_JWT_{actor}")
        if not token:
            raise ValueError(f"{name}: missing synthetic actor token for {actor}")
        headers["Authorization"] = f"Bearer {token}"
    body = json.dumps({
        "action": case["action"],
        "input": resolve(case["input"], responses),
    }).encode()
    request = urllib.request.Request(endpoint, data=body, headers=headers)
    opener = urllib.request.build_opener(urllib.request.ProxyHandler({}), NoRedirect())
    try:
        with opener.open(request, timeout=10) as response:
            status, raw = response.status, response.read()
            cache_control = response.headers.get("Cache-Control")
    except urllib.error.HTTPError as response:
        with response:
            status, raw = response.code, response.read()
            cache_control = response.headers.get("Cache-Control")
    if status != case["status"]:
        raise ValueError(f"{name}: expected HTTP {case['status']}, received {status}")
    if cache_control != "private, no-store":
        raise ValueError(f"{name}: classroom response did not require private, no-store caching")
    try:
        result = json.loads(raw)
    except ValueError:
        raise ValueError(f"{name}: response was not JSON") from None
    if not matches(result, resolve(case["expect"], responses)):
        raise ValueError(f"{name}: response did not match expected synthetic fields")
    return name, result, status


def run(endpoint, journey):
    responses = {}
    for step in journey:
        group = step if isinstance(step, list) else [step]
        if not group:
            raise ValueError("empty concurrent request group")
        names = [case["name"] for case in group]
        if len(set(names)) != len(names) or set(names).intersection(responses):
            raise ValueError("duplicate journey step name")
        with concurrent.futures.ThreadPoolExecutor(max_workers=len(group)) as pool:
            jobs = [pool.submit(call, endpoint, case, responses) for case in group]
            results = [job.result() for job in jobs]
        for name, result, status in results:
            responses[name] = result
            print(f"PASS {name} HTTP {status}", flush=True)
    if not responses:
        raise ValueError("journey contains no requests")
    print(f"{len(responses)} requests matched")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("endpoint", help="HTTP endpoint on 127.0.0.1 or ::1")
    parser.add_argument("journey", type=argparse.FileType(), help="synthetic JSON case list")
    args = parser.parse_args()
    url = urllib.parse.urlsplit(args.endpoint)
    if (
        url.scheme != "http" or url.hostname not in {"127.0.0.1", "::1"}
        or url.username is not None or url.fragment
    ):
        parser.error("endpoint must use plain HTTP on a loopback IP")
    try:
        run(args.endpoint, json.load(args.journey))
    except (KeyError, TypeError, ValueError, urllib.error.URLError, TimeoutError) as error:
        parser.exit(1, f"FAIL {error}\n")


if __name__ == "__main__":
    main()
