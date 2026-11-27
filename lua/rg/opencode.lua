local paneId = nil

local function tmux(cmd, opts)

	local result = vim.system(cmd, opts):wait()

	if result.code ~= 0 then
		return nil, result.stderr or "Unknown error"
	end

	return result.stdout, nil

end

local function getStartCommand()

	return vim.g.opencodestartcommand or "opencode"

end

local function isOpencodePane(command, start_command)

	local cmd = (command or ""):lower()
	local start = (start_command or ""):lower()
	local configured = getStartCommand():lower()

	if cmd:match("opencode") or start:match("opencode") then
		return true
	end

	if configured ~= "" and (cmd:find(configured, 1, true) or start:find(configured, 1, true)) then
		return true
	end

	return false

end

local function findOpencodePane()

	local out, err = tmux({
		'tmux', 'list-panes', '-a', '-F',
		'#{pane_id}\t#{session_name}\t#{pane_current_command}\t#{pane_start_command}'
	})

	if out == nil then
		return nil
	end

	local current_session = nil
	if vim.env.TMUX_PANE ~= nil then
		local session_out = tmux({ 'tmux', 'display-message', '-p', '#{session_name}' })
		if session_out ~= nil then
			current_session = session_out:gsub("%s+", "")
		end
	end

	local fallback = nil

	for line in out:gmatch("[^\n]+") do
		local id, session, command, start_command = line:match("([^\t]*)\t([^\t]*)\t([^\t]*)\t(.*)")
		if id ~= nil and isOpencodePane(command, start_command) then
			if vim.env.TMUX_PANE ~= nil and id == vim.env.TMUX_PANE then
				-- skip current nvim pane
			elseif current_session ~= nil and session == current_session then
				return id
			elseif fallback == nil then
				fallback = id
			end
		end
	end

	return fallback

end

local function ensureOpencodePane()

	if vim.env.TMUX_PANE == nil then
		error("Not in a tmux session")
	end

	if paneId ~= nil then
		local out = tmux({ 'tmux', 'display-message', '-p', '-t', paneId, '#{pane_id}' })
		if out ~= nil and out:gsub("%s+", "") == paneId then
			return paneId
		end
		paneId = nil
	end

	local found = findOpencodePane()
	if found ~= nil then
		paneId = found
		return paneId
	end

	local out, err = tmux({
		'tmux', 'split-window', '-h', '-l', '38%', '-P', '-F', '#{pane_id}',
		getStartCommand()
	})

	if out == nil then
		error("Failed to create tmux split: " .. err)
	end

	paneId = out:gsub("%s+", "")
	return paneId

end

local function focusTmuxPane()

	local id = ensureOpencodePane()
	local _, err = tmux({ 'tmux', 'select-pane', '-t', id })
	if err ~= nil then
		paneId = nil
		error("Failed to focus tmux pane: " .. err)
	end

end

local function sendToOpencode(text)

	local id = ensureOpencodePane()

	local _, err = tmux({ 'tmux', 'load-buffer', '-' }, { stdin = text })
	if err ~= nil then
		error("Failed to load tmux buffer: " .. err)
	end

	local _, paste_err = tmux({ 'tmux', 'paste-buffer', '-d', '-p', '-t', id })
	if paste_err ~= nil then
		error("Failed to paste to OpenCode pane: " .. paste_err)
	end

end

vim.api.nvim_create_user_command("OCTmuxPane", focusTmuxPane, {})

vim.api.nvim_create_user_command("OCReference", function(args)

	local lines = "#" .. args.line1

	if args.range > 0 and args.line2 > args.line1 then
		lines = lines .. "-" .. args.line2
	end

	sendToOpencode("@" .. vim.fn.expand("%") .. lines)
	focusTmuxPane()

end, { range = true })

vim.api.nvim_create_user_command("OCCopy", function()

	-- Save current register content
	local old_reg = vim.fn.getreg('v')
	local old_regtype = vim.fn.getregtype('v')

	-- Yank the visual selection to register 'v'
	vim.cmd('normal! gv"vy')
	local selected_text = vim.fn.getreg('v')

	-- Remove trailing spaces from empty lines
	selected_text = selected_text:gsub("[ \t]+(\n)", "%1")

	-- Restore the original register content
	vim.fn.setreg('v', old_reg, old_regtype)

	local content = "\n" .. selected_text .. "\n";

	sendToOpencode(content)
	focusTmuxPane()

end, { range = true })
