{ ... }:
{
  programs.bash.shellAliases = {
    nix-switch = "sudo -v && sudo darwin-rebuild switch --flake ~/.dotfiles#macbook";
    nix-upgrade = "sudo -v && nix flake update --flake ~/.dotfiles && sudo darwin-rebuild switch --flake ~/.dotfiles#macbook";
  };

  # Build images for the x86 servers rather than Apple Silicon.
  home.sessionVariables.DOCKER_DEFAULT_PLATFORM = "linux/amd64";
}
