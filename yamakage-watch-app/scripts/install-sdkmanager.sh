#!/usr/bin/env bash
set -euo pipefail

echo "Connect IQ SDK License: https://developer.garmin.com/connect-iq/sdk/"
read -rp "Do you accept the Garmin Connect IQ Developer Agreement? [y/N]: " ans
[[ "$ans" =~ ^[Yy]$ ]] || exit 1

curl -fsSL "https://developer.garmin.com/downloads/connect-iq/sdk-manager/connectiq-sdk-manager-linux.zip" -o /tmp/sdkmanager.zip
unzip -o /tmp/sdkmanager.zip -d /opt/garmin-sdkmanager
rm -f /tmp/sdkmanager.zip
echo "Done! Run 'sdkmanager' to launch."
