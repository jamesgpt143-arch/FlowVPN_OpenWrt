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

return m
