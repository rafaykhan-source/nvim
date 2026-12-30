local M = {}

local get_repository_url = function(remote, path)
  return remote .. path
end

M.get_github_repository_url = function(path)
  local github_remote = 'https://github.com/'
  return get_repository_url(github_remote, path)
end

return M
