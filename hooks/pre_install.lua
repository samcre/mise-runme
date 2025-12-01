-- hooks/pre_install.lua
-- Returns download information for a specific version
-- Documentation: https://mise.jdx.dev/tool-plugin-development.html#preinstall-hook

local function get_platform()
    -- RUNTIME object is provided by mise/vfox
    -- RUNTIME.osType: "Windows", "Linux", "Darwin"
    -- RUNTIME.archType: "amd64", "386", "arm64", etc.

    local os_name = RUNTIME.osType:lower()
    local arch = RUNTIME.archType

    local platform_map = {
        ["darwin"] = {
            ["amd64"] = "darwin_x86_64",
            ["arm64"] = "darwin_arm64",
        },
        ["linux"] = {
            ["amd64"] = "linux_x86_64",
            ["arm64"] = "linux_arm64",
        },
        ["windows"] = {
            ["amd64"] = "windows_x86_64",
            ["386"] = "windows_386",
        },
    }

    local os_map = platform_map[os_name]
    if os_map then
        return os_map[arch] or "linux_x86_64" -- fallback
    end

    -- Default fallback
    return "linux_x86_64"
end

function PLUGIN:PreInstall(ctx)
    local version = ctx.version
    local platform = get_platform()
    local url = "https://github.com/runmedev/runme/releases/download/v" .. version .. "/runme_" .. platform .. ".tar.gz"

    return {
        version = version,
        url = url,
        note = "Downloading runme " .. version,
    }
end
