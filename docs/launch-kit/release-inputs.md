# G13 · Adult French release inputs

Run from the repository root with Python 3 and Node.js 18 or newer. The preflight reads the adult target and invokes the production web builder in a temporary directory. It makes no network requests, leaves `web/dist` alone and never changes signing settings.

```sh
python3 tools/launch/preflight.py
```

Expect exit 1 while any `HOLD` remains. Without `--apple` the owner choices are unknown. Exit 0 means the supplied values agree with the local files. The signed build and live checks below still need evidence.

## Supply the owner choices

Keep the working files outside the checkout. Use a fresh directory for each review.

```sh
inputs="$(mktemp -d)"
cp web/company.json "$inputs/company.json"
printf '%s\n' "$inputs"
```

Save this template as `apple.json` there. Replace all four values. Leave credentials, signing keys, certificates, profiles and private reviewer contact details out of both files.

```json
{
  "team_id": "",
  "bundle_id": "",
  "device_family": "",
  "latest_build": null
}
```

- Obtain the 10-character Team ID from the enrolled Apple Developer account and the final explicit adult bundle ID from the registered App ID. Confirm the ID before the first upload.
- Choose `iphone` for device family 1 or `iphone-ipad` for families 1 and 2. The latter also requires iPad testing and 13-inch screenshots.
- Enter the highest TestFlight build number as a JSON integer. Use 0 only after confirming no prior upload. The check follows this project's integer build numbering and three-part marketing version.
- In the **copy** of `company.json`, replace the nine public fields. Use the registered legal name, entity description, public mailing address, contact phone, monitored support and privacy addresses, governing law, effective date and actual newsletter provider. The shared site includes the Kids privacy notice, which uses the phone. If no newsletter exists, review and remove those policy claims and update the required fields and tests together. Writing “none” would leave the policy inaccurate.
- Keep app and beta links empty until approved. Confirm the domain before using the candidate. Run both checks again against the exact source selected for deployment after approved edits.

```sh
python3 tools/launch/preflight.py --apple "$inputs/apple.json" --company "$inputs/company.json"
python3 -m unittest discover -s tools/launch
node web/test.mjs
```

The Apple file supplies **expected values**. A mismatch stays blocked until the Okiri target agrees. The check follows its Debug and Release configuration references, validates the local Sign in with Apple entitlement and checks the Release build number. It reads literal target settings in this project's format. For inherited settings, conditional overrides and provisioning, inspect the resolved Xcode configuration and signed archive directly.

## Evidence before a public build

- [ ] Compare the archive's team, bundle ID, device families, marketing version and build with App Store Connect. Confirm provisioning and Sign in with Apple on the App ID and in the signed entitlements. Check that the authentication provider and account-deletion service use the same client ID. Test Apple sign-in, merge, sign-out and deletion on a real device.
- [ ] Review the [policies](../legal/privacy-policy.md), [terms](../legal/terms.md), [privacy labels](app-privacy-labels.md) and [18+ listing](okiri-18-submission.md) against the candidate's enabled features. Replace the copyright token with the approved public legal name in the listing. Match French-only claims, screenshots and demo to that build.
- [ ] After an approved publication, open the home page, `/privacy`, `/terms`, `/support` and `/delete-account` over HTTPS from outside the team. Check the final response is 200, the expected page appears without sign-in, and the app opens the same destinations. Verify delivery and replies through both inboxes.
- [ ] Record date, revision, build, region, device and reviewer with the [Phase 1 acceptance run](phase-1.md#device-acceptance-run). Keep private account and learner data out of evidence.
