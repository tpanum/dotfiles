{ ... }:
{
  programs.bash.shellAliases = {
    nix-switch = "sudo -v && sudo nixos-rebuild switch --flake ~/.dotfiles#t480";
    nix-upgrade = "sudo -v && nix flake update --flake ~/.dotfiles && sudo nixos-rebuild switch --flake ~/.dotfiles#t480";
  };
}
