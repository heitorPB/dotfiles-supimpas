# Steam setup
# Entries in impermanence:
#   - .steam
#   - .local/share/Steam
#   - .local/share/gamescope
#   - .config/gamescope
{pkgs, ...}: {
  programs.gamescope = {
    enable = true;
    enableWsi = true;
    capSysNice = true;
  };

  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;

    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };

  environment.systemPackages = with pkgs; [
    mangohud
  ];
}
