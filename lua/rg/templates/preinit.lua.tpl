-- changes to `vim.g` or `vim.opt` go here:

-- Options are:
-- =============================================================================
-- BM: IDE
-- =============================================================================
--[[
	vim.g.ZenModeWidth = 140
--]]

-- =============================================================================
-- BM: Formatting
-- =============================================================================
--[[
	vim.g.enableFormatOnSave = false
	vim.g.stripTrailingWhitespacesBeforeSave = true
--]]--

-- =============================================================================
-- BM: OpenCode-Communicator
-- =============================================================================
--[[
	vim.g.opencodestartcommand = "opencode;exit"
--]]

-- =============================================================================
-- BM: Obsidian Notes
-- =============================================================================
--[[

	vim.g.obsidiantemplatesdir = nil
	vim.g.obsidiannewnotesdir = "./"
	vim.g.obsidianfrontmatter = false
	vim.g.obsidianworkspaces = {
		{
			name = "current Project",
			path = "."
		}
	}
--]]

-- =============================================================================
-- BM: CSharp / C# /DotNet
-- =============================================================================
-- if you are running a c#/dotnet project and you need to Attach to it
-- like a TUI or Server, you can make attaching easier by providing a filter
--[[
	vim.g.CsharpDebugAttachProcessFilter = "";
--]]

-- or
-- if your process writes its own PID to a file, that you can give a path
-- to that files here.
--
-- ```c#
-- 	   var pid = Environment.ProcessId.ToString();
-- 	   var pidFile = "/tmp/nvim_csharp_debug_processid";
-- 	   Directory.CreateDirectory(Path.GetDirectoryName(pidFile)!);
-- 	   File.WriteAllText(pidFile, pid);
-- 	   Console.Error.WriteLine($"Waiting for debugger... PID={pid} (written to {pidFile})");
-- 	   while (!Debugger.IsAttached) await Task.Delay(200);
-- 	   try { File.Delete(pidFile); } catch { /* NOOP */ }
-- 	```
--[[
	vim.g.CsharpDebugTargetProcessIdFile = "/tmp/nvim_csharp_debug_processid";
--]]
--
-- should you debug pipeline requier more than this, have a look in the
-- postinit.lua options instead
