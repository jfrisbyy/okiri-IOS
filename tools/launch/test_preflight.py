"""Offline G13 tests. Run with python3 -m unittest discover -s tools/launch."""
import json
import plistlib
import re
import tempfile
import unittest
from pathlib import Path

from preflight import ROOT, check_apple, check_site


class AppleTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.ios = Path(temp.name)
        self.decisions = dict(team_id="0123456789", bundle_id="test.invalid.okiri",
                              device_family="iphone-ipad", latest_build=6)
        self.entitlements = self.ios / "Okiri/Okiri.entitlements"
        self.entitlements.parent.mkdir()
        self.entitlements.write_bytes(plistlib.dumps({"com.apple.developer.applesignin": ["Default"]}))
        self.project = self.ios / "Okiri.xcodeproj/project.pbxproj"
        self.project.parent.mkdir()
        # Follow actual target/configuration references, including the other apps and tests.
        # Change only the adult settings in the temporary project, leaving the other targets alone.
        template = (ROOT / "ios/Okiri.xcodeproj/project.pbxproj").read_text()

        def configure(match):
            block = match[0]
            if "CODE_SIGN_ENTITLEMENTS = Okiri/Okiri.entitlements;" not in block:
                return block
            settings = dict(PRODUCT_BUNDLE_IDENTIFIER=self.decisions["bundle_id"],
                            DEVELOPMENT_TEAM=self.decisions["team_id"], CURRENT_PROJECT_VERSION="7",
                            MARKETING_VERSION="1.0.0", TARGETED_DEVICE_FAMILY='"1,2"')
            for field, value in settings.items():
                block = re.sub(rf'{field} = [^;]*;', f"{field} = {value};", block)
            return block

        self.pbx = re.sub(r"isa = XCBuildConfiguration;.*?\n\t\t\};", configure, template, flags=re.S)

    def problems(self, pbx=None):
        self.project.write_text(self.pbx if pbx is None else pbx)
        return "\n".join(check_apple(self.ios, self.decisions, []))

    def test_only_adult_debug_and_release_matter(self):
        self.assertEqual(self.problems(), "")
        self.assertIn("Debug", self.problems(self.pbx.replace("0123456789", '""', 1)))
        self.assertIn("Release", self.problems(self.pbx.replace("0123456789", '""')))
        self.assertIn("Release", self.problems(self.pbx.replace("name = Release;", "name = Other;")))

    def test_check_owner_choices_and_build(self):
        self.decisions.update(device_family="iphone", team_id="9999999999", latest_build=7,
                              bundle_id="test.invalid.changed")
        problems = self.problems()
        for key in ["TARGETED_DEVICE_FAMILY", "DEVELOPMENT_TEAM",
                    "PRODUCT_BUNDLE_IDENTIFIER", "CURRENT_PROJECT_VERSION"]:
            self.assertIn(key, problems)

    def test_iphone_scope_and_invalid_version(self):
        self.decisions["device_family"] = "iphone"
        phone = self.pbx.replace('TARGETED_DEVICE_FAMILY = "1,2"', "TARGETED_DEVICE_FAMILY = 1")
        self.assertEqual(self.problems(phone), "")
        self.assertIn("MARKETING_VERSION", self.problems(phone.replace("1.0.0;", "$(VERSION);")))

    def test_unsupported_settings_do_not_pass_silently(self):
        override = '"DEVELOPMENT_TEAM[sdk=iphoneos*]" = "";'
        style = "CODE_SIGN_STYLE = Automatic;"
        self.assertTrue(self.problems(self.pbx.replace(style, style + "\n" + override)))
        self.assertTrue(self.problems(self.pbx.replace("isa = PBXNativeTarget;", "isa = Other;")))

    def test_approval_cannot_override_placeholder_and_signing_checks(self):
        self.decisions.update(bundle_id="app.rork.apgxcsnbqfp5hbx27xamf", team_id="")
        pbx = self.pbx.replace("test.invalid.okiri", self.decisions["bundle_id"]).replace("0123456789", '""')
        pbx = pbx.replace("CODE_SIGN_STYLE = Automatic;", "CODE_SIGNING_ALLOWED = NO;")
        for key in ["PRODUCT_BUNDLE_IDENTIFIER", "DEVELOPMENT_TEAM", "CODE_SIGN"]:
            self.assertIn(key, self.problems(pbx))

    def test_sign_in_entitlement_is_checked_at_the_configured_path(self):
        self.assertIn("entitlement", self.problems(self.pbx.replace("Okiri/Okiri.entitlements", "missing")))
        self.entitlements.write_bytes(plistlib.dumps({"com.apple.developer.applesignin": "Default"}))
        self.assertIn("entitlement", self.problems())

    def test_no_silent_owner_defaults(self):
        self.decisions = None
        self.assertIn("--apple", self.problems())

    def test_invalid_decisions_do_not_echo_values(self):
        self.decisions.update(device_family=[], latest_build=False, arbitrary="PRIVATE-VALUE")
        problems = self.problems()
        self.assertTrue(problems)
        self.assertNotIn("PRIVATE-VALUE", problems)


class SiteTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.file = Path(temp.name) / "public.json"
        self.company = json.loads((ROOT / "web/company.json").read_text())
        self.company.update(legal_name="Site fixture", entity_description="test entity", mailing_address="Test street",
                            support_email="help@okiri.invalid", privacy_email="privacy@okiri.invalid",
                            governing_law="Test jurisdiction", effective_date="1 January 2027",
                            newsletter_provider="Test provider", contact_phone="+1 202 555 0123")

    def problems(self):
        self.file.write_text(json.dumps(self.company))
        return "\n".join(check_site(self.file, []))

    def test_production_build_checks_the_candidate(self):
        self.assertEqual(self.problems(), "")
        self.company["site_url"] = "https://other.invalid"
        problems = self.problems()
        self.assertIn("legalPrivacyPolicyURL", problems)
        self.assertIn("Marketing URL", problems)

    def test_bad_inputs_report_field_names_only(self):
        self.company.update(support_email="PRIVATE-VALUE", legal_name="{{LEGAL_NAME}}", privacy_email="")
        problems = self.problems()
        for key in ["legal_name", "support_email", "privacy_email"]:
            self.assertIn(key, problems)
        self.assertNotIn("PRIVATE-VALUE", problems)


if __name__ == "__main__":
    unittest.main()
