package = "lightapi"
version = "0.0-1"
source = {
   url = "git://local"
}
dependencies = {
   "lua >= 5.1",
   "evasive >= 0.1-1",
   "lua-cjson >= 2.1.0.10-1"
}
build = {
   type = "builtin",
   modules = {}
}
