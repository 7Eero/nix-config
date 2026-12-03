{ pkgs, ... }:

{
  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "toml" "kdl" "go" ];
    userSettings = {
      hour_format = "hour24";
      languages = {
        "Nix" = {
          language_servers = [ "nixd" "!nil" ];
        };
      };
      lsp = {
        nixd = {
          binary = {
            path = "${pkgs.nixd}/bin/nixd";
          };
        };
      };
    };
  };
}
