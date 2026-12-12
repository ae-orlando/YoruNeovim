-- Resolve Markdown and Obsidian image embeds against the note directory,
-- and against the vault attachment home when the personal notes layer is
-- present. Snacks already parses both ![alt](path) and ![[image.png]];
-- this only fixes resolution from notes that live in subfolders.
local image_cache = {}

local function resolve_image(file, src)
    src = src:gsub("|.*$", ""):gsub("^<", ""):gsub(">$", "")
    if src == "" or src:match("^%a[%w+.-]*://") then
        return nil
    end

    local note_dir = vim.fs.dirname(file)
    local key = note_dir .. "\0" .. src
    if image_cache[key] then
        return image_cache[key]
    end

    local ok, notes = pcall(require, "config.notes")
    local candidates = { note_dir .. "/" .. src }
    if ok and notes.root then
        vim.list_extend(candidates, {
            notes.root .. "/" .. src,
            notes.root .. "/attachments/" .. src,
            notes.root .. "/Excalidraw/" .. src,
        })
    end
    for _, candidate in ipairs(candidates) do
        if vim.fn.filereadable(candidate) == 1 then
            image_cache[key] = candidate
            return candidate
        end
    end
    return nil
end

return {
    {
        "MeanderingProgrammer/render-markdown.nvim",
        ft = { "markdown", "quarto" },
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        config = function()
            require("render-markdown").setup({
                enabled = true,
                file_types = { "markdown", "quarto" },
                heading = {
                    -- Level indicator lives in the sign column (gitsigns
                    -- area) instead of as an inline glyph on the heading.
                    sign = true,
                    signs = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
                    -- Hide the '#' markers with no inline icon; the heading
                    -- text starts at the left margin.
                    icons = { "" },
                    position = "inline",
                    backgrounds = {},
                    border = false,
                },
                bullet = { enabled = true },
                checkbox = { enabled = true },
                code = {
                    disable_background = true,
                    border = "thin",
                    language = true,
                },
                link = { enabled = true },
                pipe_table = { enabled = true, cell = "padded", preset = "none" },
                quote = { enabled = true },
                anti_conceal = { enabled = true },
            })
        end,
    },
    {
        "folke/snacks.nvim",
        opts = function(_, opts)
            opts.image = vim.tbl_deep_extend("force", opts.image or {}, {
                enabled = true,
                doc = {
                    enabled = true,
                    inline = false,
                    float = true,
                    max_width = 80,
                    max_height = 40,
                    wo = {
                        -- Image floats are non-focusable, so NormalNC matters.
                        -- Mapping to Normal uses the live editor background and
                        -- follows colorscheme.
                        winhighlight = "Normal:Normal,NormalNC:Normal",
                    },
                },
                img_dirs = { "attachments", "Excalidraw" },
                resolve = resolve_image,
            })

            styles = {
                snacks_image = {
                    border = true,
                    wo = {
                        winhighlight = "Normal:Normal,NormalNC:Normal",
                    },
                },
            }
            return opts
        end,
    },
}
