return {
    "DamianVCechov/hexview.nvim",
    config = function()
        require("hexview").setup()
	require("hexview").bytes_per_line = 16
    end
}
