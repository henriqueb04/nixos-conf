{
  flake.modules.nixos.cli =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        bat
        btop
        fastfetch
        fd
        file
        fzf
        gh
        git
        jq
        jujutsu
        ripgrep
        tmux
        tree
        vim
        wget
        yazi
        zip
        unzip
        _7zz-rar
        rar
        unrar
        libqalculate
      ];
      programs.yazi = {
        enable = true;
        package = pkgs.yazi.override { _7zz = pkgs._7zz-rar; };
        plugins = {
          inherit (pkgs.yaziPlugins) compress kdeconnect-send;
        };
        settings.keymap = {
          mgr = {
            prepend_keymap = [
              {
                on = [ "c" "a" "u" ];
                run = "plugin compress -phl";
                desc = "Archive selected files (password+header+level)";
              }
              {
                on = [ "c" "a" "a" ];
                run = "plugin compress";
                desc = "Archive selected files";
              }
              {
                on = [ "c" "a" "p" ];
                run = "plugin compress -p";
                desc = "Archive selected files (password)";
              }
              {
                on = [ "c" "a" "h" ];
                run = "plugin compress -ph";
                desc = "Archive selected files (password+header)";
              }
              {
                on = [ "c" "a" "l" ];
                run = "plugin compress -l";
                desc = "Archive selected files (compression level)";
              }
            ];
          };
        };
      };
    };
}
