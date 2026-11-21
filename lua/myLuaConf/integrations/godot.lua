-- Start a Godot LSP pipe server for projects that contain project.godot.
-- Paths to check for project.godot, relative to the current working directory.
local paths_to_check = { "/", "/../" }
local is_godot_project = false
local godot_project_path = ""
local cwd = vim.fn.getcwd()

for _, value in pairs(paths_to_check) do
  if vim.uv.fs_stat(cwd .. value .. "project.godot") then
    is_godot_project = true
    godot_project_path = cwd .. value
    break
  end
end

-- Start the server only if one is not already running for this project.
local is_server_running = vim.uv.fs_stat(godot_project_path .. "/server.pipe")
if is_godot_project and not is_server_running then
  vim.fn.serverstart(godot_project_path .. "/server.pipe")
end
