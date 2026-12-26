{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    qemu_kvm
    libvirt
    virt-manager
    virt-viewer
  ];

  programs.virt-manager.enable = true;
  users.groups.libvirtd.members = [ "ludofr3" ];
  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;
}
