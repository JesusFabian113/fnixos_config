{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  # Bootloader e Plymouth
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.plymouth.enable = true;
  boot.plymouth.theme = "solar";

  # Rede e Hostname
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Fuso horário e Idioma
  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "pt_BR.UTF-8";

  # Usuário padrão
  users.users.tux = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  # Pacotes básicos
  environment.systemPackages = with pkgs; [
    git
    nano
    vim
  ];

  system.stateVersion = "24.05";
}
