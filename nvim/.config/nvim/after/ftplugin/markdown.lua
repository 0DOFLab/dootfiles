-- =============================================================================
-- ┏┳┓┏━┓┏━┓╻┏ ╺┳┓┏━┓╻ ╻┏┓╻
-- ┃┃┃┣━┫┣┳┛┣┻┓ ┃┃┃ ┃┃╻┃┃┗┫
-- ╹ ╹╹ ╹╹┗╸╹ ╹╺┻┛┗━┛┗┻┛╹ ╹
-- =============================================================================

require("util.buf_types")

--==============================================================================
-- FUNCTIONS
--==============================================================================

--------------------------------------------------------------------------------
---
local function should_reflow()
  local line = vim.api.nvim_get_current_line()
  -- tables
  if line:match("^%s*|") then
    return false
  end
  -- headings
  if line:match("^%s*#") then
    return false
  end
  -- fenced code: the fence line itself, or anything inside
  if line:match("^%s*```") then
    return false
  end
  local lnum = vim.api.nvim_win_get_cursor(0)[1]
  for i = lnum - 1, 1, -1 do
    local l = vim.api.nvim_buf_get_lines(0, i - 1, i, false)[1] or ""
    if l:match("^%s*```") then
      return false
    end
    if l == "" then
      break
    end
  end
  return true
end

--------------------------------------------------------------------------------
---
local function toggle()
  local fo = vim.bo.formatoptions
  if should_reflow() then
    if not fo:find("[at]") then
      fo = fo .. "at"
    end
  else
    fo = fo:gsub("[at]", "")
  end
  vim.bo.formatoptions = fo
end

-- ==============================================================================
-- MARKDOWN HIGHLIGHTING
-- ==============================================================================

local palette = {
  heading1 = "#A3C6ED",
  heading2 = "#D1C4E9",
  heading3 = "#7FB99F",
  blockquote = "#C4F4E2",
  code = "#E5E9F0",
  fence = "#4F6F9C",
}

local function apply_md_highlights()
  -- --------------------------------------------------------------------------
  -- Traditional Vim syntax groups
  -- --------------------------------------------------------------------------

  vim.api.nvim_set_hl(0, "markdownH1", { fg = palette.heading1, bold = true })
  vim.api.nvim_set_hl(0, "markdownH2", { fg = palette.heading2, bold = true })
  vim.api.nvim_set_hl(0, "markdownH3", { fg = palette.heading3, bold = true })
  vim.api.nvim_set_hl(0, "markdownH4", { fg = palette.heading3, bold = true })
  vim.api.nvim_set_hl(0, "markdownH5", { fg = palette.heading3, bold = true })
  vim.api.nvim_set_hl(0, "markdownH6", { fg = palette.heading3, bold = true })
  vim.api.nvim_set_hl(0, "MarkdownBlockquote", { fg = palette.blockquote, italic = true })

  vim.api.nvim_set_hl(0, "markdownHeadingDelimiter", {
    fg = palette.heading1,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "markdownBlockquote", {
    fg = palette.blockquote,
    italic = true,
  })

  -- Inline code text
  vim.api.nvim_set_hl(0, "markdownCode", {
    fg = palette.code,
    bg = "NONE",
  })

  vim.api.nvim_set_hl(0, "@markup.raw.markdown_inline", {
    fg = palette.code,
    bg = "NONE",
  })

  -- Inline code backticks
  vim.api.nvim_set_hl(0, "markdownCodeDelimiter", {
    fg = palette.fence,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "@conceal.markdown_inline", {
    fg = palette.fence,
    bold = true,
  })

  -- Fenced code blocks
  vim.api.nvim_set_hl(0, "markdownCodeBlock", {
    fg = palette.code,
    bg = "NONE",
  })

  -- Neutralize underscore syntax errors
  vim.api.nvim_set_hl(0, "markdownError", {
    fg = "NONE",
    bg = "NONE",
    underline = false,
    undercurl = false,
  })

  -- --------------------------------------------------------------------------
  -- Treesitter groups
  -- --------------------------------------------------------------------------

  -- Heading text
  vim.api.nvim_set_hl(0, "@markup.heading.1.markdown", {
    fg = palette.heading1,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "@markup.heading.2.markdown", {
    fg = palette.heading2,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "@markup.heading.3.markdown", {
    fg = palette.heading3,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "@markup.heading.4.markdown", {
    fg = palette.heading3,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "@markup.heading.5.markdown", {
    fg = palette.heading3,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "@markup.heading.6.markdown", {
    fg = palette.heading3,
    bold = true,
  })

  -- Blockquotes
  vim.api.nvim_set_hl(0, "@markup.quote.markdown", {
    fg = palette.blockquote,
    italic = true,
  })

  -- Inline code
  vim.api.nvim_set_hl(0, "@markup.raw.markdown_inline", {
    fg = palette.code,
    bg = "NONE",
  })

  -- Code block body: don't override injected language highlighting
  vim.api.nvim_set_hl(0, "@markup.raw.block.markdown", {
    fg = "NONE",
    bg = "NONE",
  })

  -- Fence delimiters only
  vim.api.nvim_set_hl(0, "@punctuation.special.markdown", {
    fg = palette.fence,
    bold = true,
  })

  -- Fenced code language label
  vim.api.nvim_set_hl(0, "@label.markdown", {
    fg = palette.fence,
    bold = true,
  })

  -- Tables remain neutral
  vim.api.nvim_set_hl(0, "@markup.heading.markdown", {
    fg = "NONE",
    bg = "NONE",
  })

  vim.api.nvim_set_hl(0, "markdownTable", {
    fg = "NONE",
    bg = "NONE",
  })

  vim.api.nvim_set_hl(0, "markdownTableHeader", {
    fg = "NONE",
    bg = "NONE",
  })

  vim.api.nvim_set_hl(0, "markdownTableDelimiter", {
    fg = "NONE",
    bg = "NONE",
  })
end

apply_md_highlights()

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    if vim.bo.filetype == "markdown" then
      apply_md_highlights()
    end
  end,
})

--==============================================================================
-- Fenced code blocks – keep your existing list of languages
--==============================================================================

local fence_override = { sh = "bash=sh" }

local fences = {}
for _, ft in ipairs(ProgFileType) do
  fences[#fences + 1] = fence_override[ft] or ft
end
vim.g.markdown_fenced_languages = fences

--==============================================================================
-- COMMANDS
--==============================================================================

vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
  buffer = 0,
  callback = toggle,
})

--==============================================================================
-- CONFIGURATION
--==============================================================================

vim.opt_local.syntax = "on"
vim.opt_local.formatoptions:append("a")
vim.opt_local.wrap = true
vim.opt_local.textwidth = 80
vim.opt_local.spell = true
vim.opt_local.number = false
vim.opt_local.relativenumber = false
vim.opt_local.colorcolumn = ""
