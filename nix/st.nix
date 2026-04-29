{ pkgs, inputs }:

let
  instantiateTemplate = import ./instantiate-template.nix { inherit pkgs; };
in
pkgs.st.override {
  conf = instantiateTemplate ./st/config.h.template;
  patches = [
    inputs.st-ligatures
    inputs.st-anysize
    inputs.st-fullscreen
    inputs.st-appsync
    inputs.st-font2
    ./st/patches/truecolor.patch
  ];
  extraLibs = [ pkgs.harfbuzz ];
}
