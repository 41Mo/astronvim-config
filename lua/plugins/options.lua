local function set_clipboard()
	vim.opt.clipboard = "unnamed"
end

local function set_tmux_clipboard()
  if vim.env.TMUX then
    vim.g.clipboard = "tmux"
  elseif vim.env.WAYLAND_DISPLAY then
    vim.g.clipboard = "wl-copy"
  else
    vim.g.clipboard = "xsel"
  end
end

local function disable_editor_cfg()
	vim.g.editorconfig = false
end

local function set_colorolumn()
	vim.opt.colorcolumn = "80"
end

return {
	disable_editor_cfg(),
	set_colorolumn(),
	set_clipboard(),
	set_tmux_clipboard(),
}
