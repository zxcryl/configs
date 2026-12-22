require("config.lazy")
vim.cmd("source ~/.vimrc")

local function make_transparent()
  local groups = {'Normal', 'NormalNC', 'NormalFloat', 'SignColumn',
                  'StatusLine', 'StatusLineNC', 'EndOfBuffer'}
  for _, group in ipairs(groups) do
    vim.api.nvim_set_hl(0, group, { bg = 'NONE', ctermbg = 'NONE' })
  end
end

make_transparent()
vim.api.nvim_create_autocmd('ColorScheme', {
  callback = make_transparent,
})


local function set_term_colors()
    vim.g.terminal_color_0  = '#141218'
    vim.g.terminal_color_1  = '#ff728f'
    vim.g.terminal_color_2  = '#7fe89a'
    vim.g.terminal_color_3  = '#ffda72'
    vim.g.terminal_color_4  = '#6a7fb5'
    vim.g.terminal_color_5  = '#aa759f'
    vim.g.terminal_color_6  = '#75b5aa'
    vim.g.terminal_color_7  = '#f4efff'

    vim.g.terminal_color_8  = '#9d99a5'
    vim.g.terminal_color_9  = '#ff9fb2'
    vim.g.terminal_color_10 = '#a5ffb8'
    vim.g.terminal_color_11 = '#ffe7a5'
    vim.g.terminal_color_12 = '#8298c8'
    vim.g.terminal_color_13 = '#c28cb8'
    vim.g.terminal_color_14 = '#93d3c3'
    vim.g.terminal_color_15 = '#faf8ff'
end

vim.api.nvim_create_autocmd('TermOpen', {
    callback = set_term_colors,
})

vim.o.winborder = 'rounded'
vim.api.nvim_set_hl(0, 'NormalFloat', { bg = '#141218', ctermbg = 'Black' })
vim.api.nvim_set_hl(0, 'FloatBorder', { bg = '#141218', ctermbg = 'Black' })

vim.api.nvim_set_hl(0, 'TabLine', { bg = '#444444', fg = 'LightGrey' })
vim.api.nvim_set_hl(0, 'TabLineSel', { bg = '#222225', fg = 'White', bold = true })
vim.api.nvim_set_hl(0, 'TabLineFill', { bg = '#333333' })
