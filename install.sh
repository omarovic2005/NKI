enigma2-plugin-softcams-ncam_V15.9-r0_all
#!/bin/sh
# Enigma2 Plugin Installer Script

PLUGIN_NAME="YourPluginName"
ZIP_URL="https://raw.githubusercontent.com/omarovic2005/NKI/main/enigma2-plugin-softcams-ncam_V15.9-r0_all.zip"
TMP_ZIP="/tmp/${enigma2-plugin-softcams-ncam_V15.9-r0_all}.zip"
PLUGIN_DIR="/usr/lib/enigma2/python/Plugins/Extensions"

echo "Downloading ${enigma2-plugin-softcams-ncam_V15.9-r0_all}..."
wget -q --no-check-certificate "${https://raw.githubusercontent.com/omarovic2005/NKI/main/enigma2-plugin-softcams-ncam_V15.9-r0_all.zip}" -O "${TMP_ZIP}"

if [ ! -f "${TMP_ZIP}" ]; then
    echo "Error: Failed to download ${enigma2-plugin-softcams-ncam_V15.9-r0_all}."
    exit 1
fi

echo "Removing old version if present..."
rm -rf "${PLUGIN_DIR}/${enigma2-plugin-softcams-ncam_V15.9-r0_all}"

echo "Extracting ${enigma2-plugin-softcams-ncam_V15.9-r0_all}..."
unzip -oq "${TMP_ZIP}" -d "${PLUGIN_DIR}/"

echo "Cleaning up..."
rm -f "${TMP_ZIP}"

echo "Installation complete! Restarting Enigma2 GUI..."
killall -9 enigma2
exit 0
