return {
    'nanozuki/tabby.nvim',
    config = function()
	local theme = {
	    fill = 'TabLineFill',
	    current_tab = { fg='#FFFFFF', bg='#000000', style='bold' },
	    tab = { 'TabLine', style='' },
	}
	require('tabby').setup({
	    line = function(line)
		return {
		    line.tabs().foreach(function(tab)
			-- remove count of wins in tab with [n+] included in tab.name()
			local name = tab.name()
			local index = string.find(name, "%[%d")
			local tab_name = index and string.sub(name, 1, index - 1) or name

			-- indicate if any of buffers in tab have unsaved changes
			local modified = false
			local win_ids = require('tabby.module.api').get_tab_wins(tab.id)
			for _, win_id in ipairs(win_ids) do
			    if pcall(vim.api.nvim_win_get_buf, win_id) then
				local bufid = vim.api.nvim_win_get_buf(win_id)
				if vim.api.nvim_buf_get_option(bufid, "modified") then
				    modified = true
				    break
				end
			    end
			end


			local new = false
			if tab_name == "[No Name]" then
			    tab_name = "New File"
			    new = true
			end


			local hl = tab.is_current() and theme.current_tab or theme.tab
			if new then
			    hl = { fg = hl.fg, bg = hl.bg, style = 'italic' }
			end

			return {
			    line.sep(' ', hl, hl),
			    tab_name,
			    modified and ' [+]',
			    line.sep(' ', hl, hl),
			    hl = hl,
			}
		    end),
		    line.spacer(),
		    {
			line.sep(' ', theme.fill, theme.fill),
		    },
		    hl = theme.fill,
		}
	    end,
	})
    end,
}
