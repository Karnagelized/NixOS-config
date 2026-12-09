{ ... }:
{
  # Включает фоновую службу Docker и ставит саму утилиту
  # Задаем root директорию 2-м диском
  virtualisation.docker = {
    enable = true;

    daemon.settings."data-root" = "/mnt/storage/docker";
  };

  # Не даём Docker запуститься, пока Kingston не смонтирован.
  # Иначе данные могут попасть обратно на основной диск.
  systemd.services.docker.unitConfig.RequiresMountsFor = [
    "/mnt/storage/docker"
  ];

  # Дает вашему пользователю доступ к сокету Docker без sudo
  users.users.maksim.extraGroups = [ "docker" ];
}