module("luci.controller.flowvpn", package.seeall)

function index()
    if not nixio.fs.access("/etc/config/flowvpn") then
        return
    end

    entry({"admin", "services", "flowvpn"}, cbi("flowvpn"), _("FlowVPN"), 60).dependent = true
end
