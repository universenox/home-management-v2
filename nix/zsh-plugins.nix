{ pkgs, inputs }:

let
  mkZshPlugin = name: src: pkgs.stdenv.mkDerivation {
    name = "zsh-plugin-${name}";
    inherit src;
    installPhase = ''
      mkdir -p $out/share/zsh/plugins/${name}
      cp -r . $out/share/zsh/plugins/${name}/
    '';
  };
in

pkgs.symlinkJoin {
  name = "zsh-plugins";
  paths = [
    (mkZshPlugin "nix-zsh-completions" inputs.zplug-nix-zsh-completions)
    (mkZshPlugin "fzf-tab" inputs.zplug-fzf-tab)
    (mkZshPlugin "fzf-source" inputs.zplug-fzf-source)
    (mkZshPlugin "nix-shell" inputs.zplug-nix-shell)
    (mkZshPlugin "fast-syntax-highlighting" inputs.zplug-fast-syntax-highlighting)
    (mkZshPlugin "you-should-use" inputs.zplug-you-should-use)
    (mkZshPlugin "autosuggestions" inputs.zplug-autosuggestions)
  ];
}
