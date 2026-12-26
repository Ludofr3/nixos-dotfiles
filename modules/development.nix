{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # NOTE: Mesure les températures, tensions et vitesses des ventilateurs.
    lm_sensors
    # NOTE: Decompresse les archives ZIP.
    unzip
    # NOTE: Gere les dependances JavaScript avec Yarn Berry.
    yarn-berry
    # NOTE: Execute les projets definis avec des Makefiles.
    gnumake
    # NOTE: Edite du texte dans le terminal avec Vim.
    vim
    # NOTE: Execute les workflows GitHub Actions localement avec Docker.
    act
    # NOTE: Fournit les outils cryptographiques OpenSSL.
    openssl
  ];
}
