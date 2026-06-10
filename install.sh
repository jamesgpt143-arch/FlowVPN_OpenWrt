#!/bin/sh
# FlowVPN Installer for OpenWrt/ImmortalWrt
# Author: jamesgpt143-arch

REPO_URL="https://raw.githubusercontent.com/jamesgpt143-arch/FlowVPN_OpenWrt/main"

echo "======================================"
echo "    Installing FlowVPN for OpenWrt    "
echo "======================================"

echo "[0/4] Checking router architecture..."
if ! opkg print-architecture | grep -q "mipsel_24kc"; then
    echo "=========================================================="
    echo "  ERROR: INCOMPATIBLE ROUTER ARCHITECTURE"
    echo "  This version of FlowVPN is strictly for MediaTek MT7621"
    echo "  (mipsel_24kc) routers like JCG Q20. Installation aborted"
    echo "  to prevent breaking your internet connection."
    echo "=========================================================="
    exit 1
fi

echo "[1/4] Creating directories..."
mkdir -p /usr/lib/lua/luci/controller
mkdir -p /usr/lib/lua/luci/model/cbi
mkdir -p /etc/config
mkdir -p /etc/init.d

echo "[2/4] Downloading LuCI UI and Configs..."
curl -sL "$REPO_URL/luasrc/controller/flowvpn.lua" -o /usr/lib/lua/luci/controller/flowvpn.lua
curl -sL "$REPO_URL/luasrc/model/cbi/flowvpn.lua" -o /usr/lib/lua/luci/model/cbi/flowvpn.lua
curl -sL "$REPO_URL/root/etc/config/flowvpn" -o /etc/config/flowvpn
curl -sL "$REPO_URL/root/etc/init.d/flowvpn" -o /etc/init.d/flowvpn

chmod +x /etc/init.d/flowvpn

echo "[3/4] Downloading bypass engine (ciadpi mipsel_24kc)..."
curl -sL "$REPO_URL/bin/ciadpi" -o /usr/bin/ciadpi
chmod +x /usr/bin/ciadpi

echo "[4/4] Starting services..."
/etc/init.d/rpcd restart
rm -f /tmp/luci-indexcache

echo "======================================"
echo "    FlowVPN Installed Successfully!   "
echo "======================================"
echo "Please refresh your browser."
echo "You can find it under: Services -> FlowVPN"
