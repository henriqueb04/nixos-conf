{
  flake.modules.homeManager.emacs =
    {
      config,
      pkgs,
      inputs,
      ...
    }:
    let
      qml-support = inputs.nix-qml-support.packages.${pkgs.system};

      # This is for svelte-ts-mode
      tree-sitter-grammars-svelte = pkgs.tree-sitter.buildGrammar {
        language = "svelte";
        version = "v1.0.2";
        src = pkgs.fetchFromGitHub {
          owner = "tree-sitter-grammars";
          repo = "tree-sitter-svelte";
          rev = "774a65aea563accc35f5d45fafa4d96ec5761f57";
          hash = "sha256-mkw3s0pZQ6ry+fiTk2fJeKVA7Nqyv2Z2R1AFZknzpFM=";
        };
      };

      emacs = (
        (pkgs.emacsPackagesFor (
          pkgs.emacs.override {
            # withX = true;
            # toolkit = "lucid";
            # withImageMagick = true;
            withPgtk = true;
          }
        )).emacsWithPackages
          (p: [
            p.breadcrumb
            p.pdf-tools
            p.vterm
            (p.treesit-grammars.with-grammars (
              grammars:
              (
                (map (
                  x: if (x == grammars.tree-sitter-svelte) then tree-sitter-grammars-svelte else x
                ) pkgs.tree-sitter.allGrammars)
                ++ [
                  qml-support.tree-sitter-qmljs
                ]
              )
            ))
          ])
      );
      emacs-deps = with pkgs; [
        nerd-fonts.symbols-only
        emacs-lsp-booster
        (hunspell.withDicts (
          dicts: with dicts; [
            pt_BR
            en_US
          ]
        ))
        copilot-language-server
	python3
      ];

      # emacs cli runner
      em = pkgs.writeShellApplication {
        name = "em";
        runtimeInputs = [ emacs ] ++ emacs-deps;
        text = ''
          if [[ "$(emacsclient -e '(daemonp)')" != "t" ]]; then
            echo "Starting daemon..."
            emacs --daemon;
            sleep 10;
          fi
          if [[ "$(emacsclient -e '(length (frame-list))')" -eq "1" ]]; then
            emacsclient -nc "$@"
          else
            emacsclient -n "$@"
          fi
        '';
      };
    in
    {
      home.packages = [ em ] ++ emacs-deps;
      programs.emacs.enable = true;
      programs.emacs.package = emacs;
      services.emacs.enable = true;
      services.emacs.package = emacs;
      xdg.configFile."emacs/config.org".source =
        config.lib.file.mkOutOfStoreSymlink "${config.dotfileDir}/.config/emacsconf/config.org";
      xdg.configFile."emacs/init.el".source =
        config.lib.file.mkOutOfStoreSymlink "${config.dotfileDir}/.config/emacsconf/init.el";
      xdg.configFile."emacs/early-init.el".source =
        config.lib.file.mkOutOfStoreSymlink "${config.dotfileDir}/.config/emacsconf/early-init.el";
      xdg.configFile."emacs/eatt" = {
        source = config.lib.file.mkOutOfStoreSymlink "${config.dotfileDir}/.config/emacsconf/eatt";
        recursive = true;
      };
    };
}
