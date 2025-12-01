-- metadata.lua
-- Plugin metadata and configuration
-- Documentation: https://mise.jdx.dev/tool-plugin-development.html#metadata-lua

PLUGIN = { -- luacheck: ignore
    -- Required: Tool name (lowercase, no spaces)
    name = "runme",

    -- Required: Plugin version (not the tool version)
    version = "1.0.0",

    -- Required: Brief description of the tool
    description = "A mise tool plugin for runme, a DevOps Notebooks Built with Markdown",

    -- Required: Plugin author/maintainer
    author = "samcre",

    -- Optional: Repository URL for plugin updates
    updateUrl = "https://github.com/samcre/mise-runme",

    -- Optional: Minimum mise runtime version required
    minRuntimeVersion = "0.2.0",

    -- Optional: Legacy version files this plugin can parse
    -- legacyFilenames = {
    --     ".runme-version",
    --     ".runmerc"
    -- }
}
