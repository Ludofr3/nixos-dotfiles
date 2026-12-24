{ config, pkgs, inputs, ... }:
{
  users.users.ludofr3 = {
    isNormalUser = true;
    description = "ludofr3";
    extraGroups = [ "networkmanager" "wheel" "libvirtd"];
    packages = with pkgs; [];
    openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHVll61oWhU4XY8aR9aIZ1vkHm7tau/dJOULPc1CN61V ludofr3@nixos" ]; # FIXME: Fake key, you will be change it

  };
}
