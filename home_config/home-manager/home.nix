{ config, pkgs, ... }:
let
  homefiles = "${config.home.homeDirectory}/nixos_zero/home_config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
in
{
  home.username = "zero";
  home.homeDirectory = "/home/zero";
 #set cursor size and font dpi (4K)
 # xresources.properties = {
 #   "Xcursor.size" = 16;
 #   "Xft.dpi" = 172;
 # };


  home.packages = with pkgs;[
    zip
    unzip
    ripgrep
    fzf
    tree
    fd
    alacritty
  ];

  programs.neovim = {
    enable =true;
    withRuby = true;
    withNodeJs = true;
    extraPackages = with pkgs;[
      rust-analyzer
      rustfmt
      gopls
      go
      ruff
      lua-language-server
      typescript-language-server
      vscode-langservers-extracted
      tailwindcss-language-server
      pyright
      tree-sitter
      nil
      nixpkgs-fmt
      nixfmt-rfc-style
      gcc
      clang-tools
      stylua
      xclip
      lua51Packages.luarocks
      lua51Packages.lua
      python313Packages.python
      python313Packages.pylatexenc
      python313Packages.pynvim
      rubyPackages.racc
      perl
      viu chafa ueberzugpp
    ];
            #++ [(python312.withPackages (ps: with ps; [pip pynvim]))];
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
    bashrcExtra = ''
      export PATH="$PATH:$HOME/bin:$HOME/.local/bin:$HOME/go/bin"
    '';
  };

  programs.starship.enable = true;
  programs.zoxide.enable =true;
  # neovim
  #home.file.".config/nvim".source = /home/zero/nixos_zero/home_config/nvim/;
  xdg.configFile."nvim" = {
    # source = config.lib.file.mkOutOfStoreSymlink "/home/zero/nixos_zero/home_config/nvim/";
    source = create_symlink "${homefiles}/nvim/";
    recursive = true;
  };

  xdg.configFile."home-manager" = {
    # source = config.lib.file.mkOutOfStoreSymlink "/home/zero/nixos_zero/home_config/home-manager/";
    source = create_symlink "${homefiles}/home-manager/";
    recursive = true;
  };

  xdg.configFile."alacritty" = {
    # source = config.lib.file.mkOutOfStoreSymlink "/home/zero/nixos_zero/home_config/alacritty/";
    source = create_symlink "${homefiles}/alacritty/";
    recursive = true;
  };

  home.stateVersion = "25.05";
}
