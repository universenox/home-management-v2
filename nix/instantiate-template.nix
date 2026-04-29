# Reads colors.json and returns a function: templatePath -> instantiated string.
{ pkgs }:
let
  lib = pkgs.lib;
  colors = builtins.fromJSON (builtins.readFile ../colors.json);
  colorVars = [ "base00" "base01" "base02" "base03" "base04" "base05" "base06" "base07"
                "base08" "base09" "base0A" "base0B" "base0C" "base0D" "base0E" "base0F" ];
in
templatePath:
  builtins.foldl'
    (acc: var: builtins.replaceStrings [ "{{ ${var} }}" ] [ colors.${var} ] acc)
    (builtins.readFile templatePath)
    colorVars
