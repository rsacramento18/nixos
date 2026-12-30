{
  config,
  lib,
  pkgs,
  zen-browser,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./wooting.nix
    ./hhkb.nix
    ./bluetooth.nix
  ];

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = [ "python3.13-ecdsa-0.19.2" ];
  security.rtkit.enable = true;

  fileSystems."/home/rsacramento/Vader" = {
    device = "/dev/disk/by-uuid/60a4b844-fa4c-4e08-a865-2aef749ef586";
    fsType = "ext4";
    options = [ "defaults" ];
  };

  systemd.tmpfiles.rules = [
    "Z /home/rsacramento/Vader 0755 rsacramento users -"
    "d /usr/local/lib 0755 root root -"
    "L+ /usr/local/lib/libpteidpkcs11.so - - - - ${pkgs.autenticacao-gov-pt-bin}/app/lib/libpteidpkcs11.so"
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-generations 5";
  };

  qt = {
    enable = true;
    platformTheme = "gnome"; # qgnomeplatform reads GTK settings → dark palette + Colloid-Dark icons
    style = "breeze"; # must be in the gnome set (assertion); kdePackages.breeze already installed
  };

  networking.hostName = "zeus"; # Define your hostname.
  networking.networkmanager.enable = true;

  # Bluetooth stack + adapter selection live in ./bluetooth.nix

  time.timeZone = "Europe/Lisbon";

  services.displayManager.ly.enable = true;
  services.displayManager.defaultSession = "mango";
  services.xserver.videoDrivers = [ "amdgpu" ];

  hardware.amdgpu.overdrive.enable = true; # enables overdrive/undervolt via ppfeaturemask
  services.lact.enable = true;

  services.lact.settings.gpus."1002:747E-1DA2:D475-0000:0c:00.0" = {
    fan_control_enabled = true;
    fan_control_settings = {
      mode = "curve";
      interval_ms = 500;
      curve = {
        "30" = 0.20;
        "50" = 0.35;
        "65" = 0.55;
        "80" = 0.80;
        "90" = 1.0;
      };
    };
    pmfw_options = {
      zero_rpm = false; # stop fan-stop cycling (works on your 6.18 kernel)
      zero_rpm_threshold = 50;
      target_temperature = 80;
    };
    clocks_configuration.voltage_offset = -50; # mV undervolt; tune via stress test
    power_cap = 263; # W, stock limit
  };

  console.keyMap = "pt-latin1";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  services.udisks2.enable = true;
  services.devmon.enable = true;

  services.openssh.enable = true;
  programs.ssh = {
    startAgent = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  # Enable card reader support
  services.pcscd.enable = true;
  services.sunshine = {
    package = pkgs.unstable.sunshine;
    enable = true;
    autoStart = true; # optional: starts Sunshine automatically on login
    capSysAdmin = true;
    openFirewall = true;
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      47984
      47989
      47990
      48010
    ];
    allowedUDPPortRanges = [
      {
        from = 47998;
        to = 48000;
      }
      {
        from = 8000;
        to = 8010;
      }
    ];
  };

  services.printing = {
    enable = true;
    drivers = [ pkgs.hplip ];
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  users.users.rsacramento = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
      "input"
      "uinput"
      "power"
      "dialout"
    ];
    packages = with pkgs; [
      tree
    ];
  };

  environment.systemPackages = with pkgs; [
    neovim
    fastfetch
    zsh
    bat
    wget
    git
    foot
    feh
    yazi
    emacsPackages.vterm
    pavucontrol
    pulseaudio
    easyeffects
    emacs
    steam
    mangohud
    quickshell
    libnotify
    protonplus
    wl-clipboard
    wdisplays
    swaybg
    nwg-displays
    unstable.ghostty
    unstable.discord
    unstable.opencode
    kdePackages.breeze
    pcsc-tools # pcsc_scan — verify the reader is detected
    opensc # opensc-tool / pkcs11-tool — talk to the card
    unstable.autenticacao-gov-pt-bin # eidguiV2 GUI + libpteidpkcs11.so middleware
    libmtp
    jmtpfs
    usbutils
    cmake
    zip
    bluetui
    blueman
    zen-browser.packages.${pkgs.system}.default
    adafruit-nrfutil
  ];

  services.emacs = {
    enable = true;
  };

  programs.firefox.enable = true;
  programs.firefox.policies.SecurityDevices.Add.CartaoCidadao = "/usr/local/lib/libpteidpkcs11.so";

  programs.mango.enable = true;
  programs.zsh.enable = true;
  programs.gamemode.enable = true;
  programs.dconf.enable = true;

  programs.steam = {
    enable = true;
    extest.enable = true;
    gamescopeSession.enable = true;

  };

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      openssl
    ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  system.stateVersion = "26.05";
}
