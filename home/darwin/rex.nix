{ pkgs, ... }:
{
  # Rex, Superlogical's terminal multiplexer. The app attaches to sessions; the
  # `rex` command manages them, here or on a remote server.
  home.packages = [ pkgs.rex-app ];

  programs.rex = {
    enable = true;
    # Needs programs.ssh, but ~/.ssh/config isn't managed here. Without it Rex
    # terminals use TERM=xterm-256color, which works on every remote host.
    sshGuard = false;
  };
}
