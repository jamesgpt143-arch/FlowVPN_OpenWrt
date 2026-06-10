m = Map("flowvpn", translate("FlowVPN"), translate("Isang mabilis at lightweight na proxy para sa Smart Unli Data bypass gamit ang CIADPI/ByeDPI engine."))

s = m:section(TypedSection, "flowvpn", translate("General Settings"))
s.anonymous = true

e = s:option(Flag, "enabled", translate("Enable FlowVPN"))
e.rmempty = false

p = s:option(ListValue, "payload", translate("Payload Mode"))
p:value("Smart Unli Data", "Smart Unli Data (opensignal.com)")
p:value("Custom", "Custom Bug Host / SNI")
p.default = "Smart Unli Data"

c = s:option(Value, "custom_sni", translate("Custom SNI"))
c:depends("payload", "Custom")
c.placeholder = "Ilagay ang sariling SNI dito..."

adv = m:section(TypedSection, "flowvpn", translate("Advanced Settings"))
adv.anonymous = true

udp = adv:option(Flag, "block_udp", translate("Block UDP (Disable QUIC)"))
udp.rmempty = false
udp.description = translate("Force YouTube/Facebook to use TCP so they can be bypassed.")

ads = adv:option(Flag, "block_ads", translate("Block Ads (AdGuard DNS)"))
ads.rmempty = false
ads.description = translate("Block annoying ads across your entire network.")

return m
