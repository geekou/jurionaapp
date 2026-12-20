#!/usr/bin/env bash
set -euo pipefail

signing_config=ios/Flutter/ReleaseSigning.xcconfig
test ! -e "$signing_config"
temp=$(mktemp -d "$RUNNER_TEMP/juriona-ios-sign.XXXXXX")
keychain="$temp/signing.keychain-db"
profile_destination=''
cleanup() {
  security delete-keychain "$keychain" >/dev/null 2>&1 || true
  if [[ -n "$profile_destination" ]]; then rm -f "$profile_destination"; fi
  rm -f "$signing_config"
  rm -rf "$temp"
}
trap cleanup EXIT

printf '%s' "$IOS_CERTIFICATE_BASE64" | base64 -D > "$temp/certificate.p12"
printf '%s' "$IOS_PROVISIONING_PROFILE_BASE64" | base64 -D > "$temp/profile.mobileprovision"
unset IOS_CERTIFICATE_BASE64 IOS_PROVISIONING_PROFILE_BASE64
security cms -D -i "$temp/profile.mobileprovision" -o "$temp/profile.plist"

profile_uuid=$(python3 - "$temp" "$signing_config" <<'PY'
import datetime
import plistlib
import re
import sys
from pathlib import Path

temp, config = map(Path, sys.argv[1:])
profile = plistlib.loads((temp / 'profile.plist').read_bytes())
team = profile['TeamIdentifier'][0]
prefix, _, bundle_id = profile['Entitlements']['application-identifier'].partition('.')
uuid = profile['UUID']
if (not profile.get('ProvisionedDevices')
    or profile.get('ProvisionsAllDevices')
    or profile['Entitlements'].get('get-task-allow')
    or profile['ExpirationDate'] <= datetime.datetime.now(datetime.timezone.utc).replace(tzinfo=None)
    or not re.fullmatch(r'[A-Z0-9]{10}', team)
    or not re.fullmatch(r'[A-Z0-9]{10}', prefix)
    or not re.fullmatch(r'[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)+', bundle_id)
    or not re.fullmatch(r'[0-9A-Fa-f-]{36}', uuid)):
    sys.exit('A valid Ad Hoc provisioning profile with an explicit bundle identifier and registered devices is required.')

config.write_text(f'''JURIONA_IOS_BUNDLE_IDENTIFIER = {bundle_id}
DEVELOPMENT_TEAM = {team}
CODE_SIGN_STYLE = Manual
CODE_SIGN_IDENTITY[sdk=iphoneos*] = Apple Distribution
PROVISIONING_PROFILE_SPECIFIER = {uuid}
''')
with (temp / 'ExportOptions.plist').open('wb') as out:
    plistlib.dump({
        'method': 'release-testing',
        'signingStyle': 'manual',
        'signingCertificate': 'Apple Distribution',
        'teamID': team,
        'provisioningProfiles': {bundle_id: uuid},
        'thinning': '<none>',
    }, out)
print(uuid)
PY
)

keychain_password=$(openssl rand -hex 24)
security create-keychain -p "$keychain_password" "$keychain"
security set-keychain-settings -lut 21600 "$keychain"
security unlock-keychain -p "$keychain_password" "$keychain"
security import "$temp/certificate.p12" -k "$keychain" -P "$IOS_CERTIFICATE_PASSWORD" -T /usr/bin/codesign
unset IOS_CERTIFICATE_PASSWORD
security set-key-partition-list -S apple-tool:,apple: -s -k "$keychain_password" "$keychain" >/dev/null
security list-keychains -d user -s "$keychain"
security find-identity -v -p codesigning "$keychain" | grep -F 'Apple Distribution:'

profiles="$HOME/Library/Developer/Xcode/UserData/Provisioning Profiles"
mkdir -p "$profiles"
profile_destination="$profiles/$profile_uuid.mobileprovision"
install -m 600 "$temp/profile.mobileprovision" "$profile_destination"

flutter build ipa --release --export-options-plist="$temp/ExportOptions.plist"
ipa=(build/ios/ipa/*.ipa)
test "${#ipa[@]}" -eq 1
test -s "${ipa[0]}"
unzip -tq "${ipa[0]}"
unzip -q "${ipa[0]}" -d "$temp/verify"
app=("$temp"/verify/Payload/*.app)
test "${#app[@]}" -eq 1
test -s "${app[0]}/embedded.mobileprovision"
codesign --verify --deep --strict "${app[0]}"
mkdir -p dist
cp "${ipa[0]}" dist/juriona-ios.ipa
