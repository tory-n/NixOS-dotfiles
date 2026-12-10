{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    # ../../home/hyprland-home.nix
    ../../home/gtk-home.nix
  ];

  home.username = "toryn";
  home.homeDirectory = "/home/toryn";
  home.stateVersion = "26.05";

  home.packages = [
    pkgs.ripgrep
  ];
  
  home.file."Documents/Obsidian Vault/source".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/NixOS-dotfiles";

  home.file."${config.home.homeDirectory}/.config/niri/config.kdl".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/NixOS-dotfiles/niri/config.kdl";

  # laptop-only (battery alerts)
  services.poweralertd.enable = true;
}
