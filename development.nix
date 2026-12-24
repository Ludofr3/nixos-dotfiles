{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    lm_sensors
    unzip
    yarn-berry
    gnumake
    vim
    act
    openssl
  ];
}
