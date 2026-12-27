{ ... }:
{
  # Декларативная установка и обновление Flatpak приложений
  services.flatpak = {
    enable = true;

    packages = [
      "org.pgadmin.pgadmin4"
      # Браузер Zen
      "app.zen_browser.zen"
      "com.usebottles.bottles"
    ];

    overrides.settings."com.usebottles.bottles".Context.filesystems = [
      "/mnt/storage/Games/Bottles:rw"
    ];

    update.auto = {
      enable = true;
      onCalendar = "weekly";
    };
  };
}
