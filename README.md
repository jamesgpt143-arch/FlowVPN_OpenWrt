# FlowVPN for OpenWrt/ImmortalWrt

Isang magaan at mabilis na VPN Bypass Proxy (na nakabase sa CIADPI/ByeDPI engine) na may sariling Web UI (LuCI) para sa ImmortalWrt/OpenWrt.

## Features
- **1-Click Installation:** Madaling i-install gamit ang SSH.
- **Auto-Detect Firewall:** Compatible sa lumang `fw3` (iptables) at bagong `fw4` (nftables).
- **LuCI Web Interface:** Nasa "Services -> FlowVPN" ang dashboard menu kung saan madali mong mapapalitan ang payload o SNI.
- **Transparent Proxy:** Automatic na na-ba-bypass ang internet para sa lahat ng cellphone, TV, at PC na naka-connect sa WiFi ng router mo nang wala nang babaguhin sa device settings nila.

## How to Install (Para sa iba)

Kapag na-upload mo na ang repository na ito sa iyong mismong GitHub account, pwede mo nang ipamigay ang command na ito sa mga tao:

```sh
sh -c "$(curl -sL https://raw.githubusercontent.com/jamesgpt143-arch/FlowVPN_OpenWrt/main/install.sh)"
```
*(Siguraduhin lang na papalitan nila ang `flame143` kung iibahin mo ang username mo).*

## Requirements
1. OpenWrt o ImmortalWrt Firmware (Nasubukan sa MediaTek MT7621 / mipsel_24kc).
2. Internet connection sa router (para ma-download ang installer).

## Structure
- `bin/ciadpi`: Ang mismong proxy binary file.
- `install.sh`: Ang 1-click script na kukuha ng lahat.
- `luasrc/`: Ang Web UI files para sa LuCI.
- `root/`: Ang background scripts at configs ng system.
