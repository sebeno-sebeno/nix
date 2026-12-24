
{ inputs, config, pkgs, ... }:

{
  imports = [
    inputs.luciole.homeModules.default
  ];

  # Luciole
  programs.luciole = {
    enable = true;

    settings = {
      browser = {
        view_mode = "list";
        show_hidden = true;
      };
    };
  };

  # Home Manager
  home.username = "mad";
  home.homeDirectory = "/home/mad";
  home.stateVersion = "26.11";

  # Git
  programs.git.enable = true;

  # Bash
  programs.bash = {
    enable = true;

    shellAliases = {
      mad = "echo eline";
      nxf = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#nixos-btw";
      vim = "nvim";
      doas = "sudo";
    };
  initExtra = ''
eval "$(starship init bash)"
  '';
};

  # Packages
  home.packages = with pkgs; [
    neovim
    ripgrep
    nil
    nixpkgs-fmt
    nodejs
    gcc
    python3
    fastfetch
    starship
  ];
}
