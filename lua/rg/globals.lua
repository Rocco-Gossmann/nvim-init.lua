vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true
vim.g.zig_fmt_autosave = 0
vim.g.tmux_navigator_no_mappings = 1
vim.g.enableFormatOnSave = nil
vim.g.stripTrailingWhitespacesBeforeSave = true


vim.g.opencodestartcommand = "opencode;exit"

-- =============================================================================
-- BM: CSharp / C# /DotNet
-- =============================================================================
-- if you are running a c#/dotnet project and you need to Attach to it
-- like a TUI or Server, you can make attaching easier by providing a filter
vim.g.CsharpDebugAttachProcessFilter = "";
-- or
-- if your process writes its own PID to a file, that you can give a path
-- to that files here.
--
-- ```c#
-- 	   var pid = Environment.ProcessId.ToString();
-- 	   var pidFile = "/tmp/kanbanparser_debugpid";
-- 	   Directory.CreateDirectory(Path.GetDirectoryName(pidFile)!);
-- 	   File.WriteAllText(pidFile, pid);
-- 	   Console.Error.WriteLine($"Waiting for debugger... PID={pid} (written to {pidFile})");
-- 	   while (!Debugger.IsAttached) await Task.Delay(200);
-- 	   try { File.Delete(pidFile); } catch { /* NOOP */ }
-- 	```
vim.g.CsharpDebugTargetProcessIdFile = "";

-- =============================================================================
-- BM: Obsidian Notes
-- =============================================================================
vim.g.obsidiantemplatesdir = nil
vim.g.obsidiannewnotesdir = "./"
vim.g.obsidianfrontmatter = false
vim.g.obsidianworkspaces = {
	{
		name = "current Project",
		path = "."
	}
}
