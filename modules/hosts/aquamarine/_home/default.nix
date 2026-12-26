{
  self,
  ...
}:
{
  imports = (with self.modules.homeManager; [
    direnv
    emacs
    # intellij
    foot
    neovim
    niri
    nixDev
    syncthing
    vpn
    theming
    zsh
    gpg
  ]);

  config = {
    home.stateVersion = "24.11";
  };
}
