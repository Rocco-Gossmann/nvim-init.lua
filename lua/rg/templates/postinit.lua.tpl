-- Changes to loaded plugins and DAP configurations go here

-- Options are

-- =============================================================================
-- BM: C# CSharp DotNet
-- =============================================================================
-- NOTE: check the options in `preinit.lua` first
--       if you can't attach to you your project via
--       vim.g.CsharpDebugTargetProcessIdFile = "/tmp/nvim_csharp_debug_processid";
--       or
--       vim.g.CsharpDebugAttachProcessFilter = "";
-- then you can override the launch routine here:
--[[
require("dap").configurations.cs = {
 	{
 		name = "launch - netcoredbg",
 		type = "coreclr",
 		request = "launch",
 		program = vim.fn.getcwd() .. "/path/to/your_application.dll"
 -- or privide a function to also handles building
 		program = function()
 			vim.cmd("silent !dotnet build 1>/tmp/dotnet.build.log 2>/tmp/dotnet.build.log");
			return vim.fn.getcwd() .. "/path/to/your_application.dll"
 		end

 	},
 }
 --]]
