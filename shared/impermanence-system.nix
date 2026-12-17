# System wide Impermanence configuration
# NOTE: not in hosts/core.nix because I don't have impermanence on desk03 yet
{chaotic, ...}: {
  # ZFS-based impermanence
  chaotic.zfs-impermanence-on-shutdown = {
    enable = true;
    volume = "zroot/ROOT/empty";
    snapshot = "start";
  };

  # Persistent files
  environment.persistence."/var/persistent" = {
    hideMounts = true;
    directories = [
      # Critical directories to keep
      "/etc/NetworkManager/system-connections"
      "/etc/nixos"
      "/etc/ssh"
      "/var/lib/bluetooth"
      "/var/lib/containers"
      "/var/lib/cups"
      "/var/lib/docker"
      {
        directory = "/var/lib/iwd";
        mode = "u=rwx,g=,o=";
      }
      "/var/lib/nixos"
      "/var/lib/rancher" # For K3s
      "/var/lib/systemd"
      "/var/lib/upower"

      # Not that important but good to keep
      # TODO: move this to another partition to simplify backup?
      "/var/cache"
      "/var/log"
      "/var/spool"
    ];
    files = [
      "/etc/machine-id"
    ];

    # Files and directories for root user
    users.root = {
      # home = "/root";
      directories = [
        {
          directory = ".gnupg";
          mode = "0700";
        }
        {
          directory = ".ssh";
          mode = "0700";
        }
      ];
    };

    # Files and directories for my user
    users.h = {
      directories = [
        {
          directory = ".aws";
          mode = "0700";
        }
        {
          directory = ".gnupg";
          mode = "0700";
        }
        ".claude/"
        ".codex/"
        ".config/asciinema"
        ".config/btop"
        ".config/calibre"
        ".config/darktable"
        ".config/exercism"
        ".config/gamescope"
        ".config/gcloud"
        ".config/helm"
        ".config/k9s"
        ".config/keepassxc"
        ".config/nvim"
        ".config/obsidian"
        ".config/OrcaSlicer"
        ".config/pasteur-chrome"
        ".config/qBittorrent"
        ".config/rclone"
        ".config/spotify"
        ".config/uv"
        ".config/zed"
        ".kube"
        ".local/share/Anki2"
        ".local/share/containers"
        ".local/share/direnv"
        ".local/share/gamescope"
        ".local/share/nvim" # Mainly for tree-sitter parsers/queries
        ".local/share/orca-slicer"
        ".local/share/qBittorrent"
        ".local/share/Steam"
        ".local/share/TelegramDesktop"
        ".local/share/uv"
        ".local/share/zed"
        ".mozilla"
        ".ssh"
        ".steam"
        "Calibre Library"
        "Downloads"
        "drive" # TODO: remove when NAS gets ready
        "gdrive"
        "projects"

        # Not that critical, but helpful to keep around.
        ".cache/anki"
        ".cache/calibre"
        ".cache/darktable"
        ".cache/helm"
        ".cache/keepassxc"
        ".cache/mesa_shader_cache"
        ".cache/mozilla"
        ".cache/orca-slicer"
        ".cache/pip"
        ".cache/pre-commit"
        ".cache/prek"
        ".cache/spotify"
        ".cache/uv"
        ".config/packer"
        "go" # WHY NOT IN .cache/go ???????
      ];
      files = [
        ".bash_history"
        ".claude.json"
        ".claude.json.backup"
      ];
    };
  };

  # Shadow can't be added to persistent
  # Hashes generated with mkpasswd
  users.users."root".hashedPassword = "$y$j9T$En/tncDLL/8mNvg4LTYB3.$NI9ucL2URMZxMIXK5IvQzBsvQVayjOmOUNCplOtxyT9"; # NixPass3wold!
  users.users."h".hashedPassword = "$y$j9T$x4IC.F3ZmiYzMDFfmxwYo0$NfThb527VpBcBylPEefO59NCoWlEkfwS1ga0FS5hITC";
}
