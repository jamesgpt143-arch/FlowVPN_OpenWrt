#!/bin/sh
# FlowVPN Uninstaller for OpenWrt/ImmortalWrt

echo "======================================"
echo "   Uninstalling FlowVPN for OpenWrt   "
echo "======================================"

echo "[1/3] Stopping service and clearing firewall rules..."
/etc/init.d/flowvpn stop 2>/dev/null
/etc/init.d/flowvpn disable 2>/dev/null

echo "[2/3] Deleting files..."
rm -f /usr/lib/lua/luci/controller/flowvpn.lua
rm -f /usr/lib/lua/luci/model/cbi/flowvpn.lua
rm -f /etc/config/flowvpn
rm -f /etc/init.d/flowvpn
rm -f /usr/bin/ciadpi

echo "[3/3] Restarting UI services..."
/etc/init.d/rpcd restart
rm -f /tmp/luci-indexcache

echo "======================================"
echo "   FlowVPN Uninstalled Successfully!  "
echo "======================================"
