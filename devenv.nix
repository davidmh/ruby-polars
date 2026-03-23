{ pkgs, ... }:

let
  testDatabase = { name = "polars_ruby_test"; };
in
{
  packages = [
    pkgs.libyaml
    pkgs.pkg-config
    pkgs.mysql84
    pkgs.zlib
    pkgs.openssl
    pkgs.zstd
  ];

  languages.rust.enable = true;
  languages.ruby.enable = true;
  services.postgres = {
    enable = true;
    initialDatabases = [ testDatabase ];
  };
  services.mysql = {
    enable = true;
    package = pkgs.mysql84;
    initialDatabases = [ testDatabase ];
  };
}
