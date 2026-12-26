{ ... }:
{
  services.fail2ban.enable = true;
  security.polkit.enable = true;

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = [ "ludofr3" ];
    };
  };
}
