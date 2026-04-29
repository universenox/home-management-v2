{
  description = "Home environment configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # st patches
    st-ligatures = {
      url = "https://st.suckless.org/patches/ligatures/0.9/st-ligatures-20240105-0.9.diff";
      flake = false;
    };
    st-anysize = {
      url = "https://st.suckless.org/patches/anysize/st-expected-anysize-0.9.diff";
      flake = false;
    };
    st-fullscreen = {
      url = "https://st.suckless.org/patches/fullscreen/st-fullscreen-0.8.5.diff";
      flake = false;
    };
    st-appsync = {
      url = "https://st.suckless.org/patches/sync/st-appsync-20200618-b27a383.diff";
      flake = false;
    };
    st-font2 = {
      url = "https://st.suckless.org/patches/font2/st-font2-0.8.5.diff";
      flake = false;
    };

    # Zsh plugins
    zplug-nix-zsh-completions = {
      url = "github:spwhitt/nix-zsh-completions";
      flake = false;
    };
    zplug-fzf-tab = {
      url = "github:Aloxaf/fzf-tab";
      flake = false;
    };
    zplug-fzf-source = {
      url = "github:Freed-Wu/fzf-tab-source";
      flake = false;
    };
    zplug-nix-shell = {
      url = "github:chisui/zsh-nix-shell";
      flake = false;
    };
    zplug-fast-syntax-highlighting = {
      url = "github:zdharma-continuum/fast-syntax-highlighting";
      flake = false;
    };
    zplug-you-should-use = {
      url = "github:MichaelAquilina/zsh-you-should-use";
      flake = false;
    };
    zplug-autosuggestions = {
      url = "github:zsh-users/zsh-autosuggestions";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };

    in
    {
      packages.${system}.default = import ./nix/packages.nix {
        inherit pkgs inputs;
      };
    };
}
