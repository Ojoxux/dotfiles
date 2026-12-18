{ config, dotfilesPath, ... }:
{
  home.file.".local/bin/rex".source =
    config.lib.file.mkOutOfStoreSymlink "/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex";

  xdg.configFile = {
    "rex/init.lua".source = config.lib.file.mkOutOfStoreSymlink (dotfilesPath "config/rex/init.lua");
    "rex/themes" = { source = dotfilesPath "config/ghostty/themes"; recursive = true; };
  };
}
