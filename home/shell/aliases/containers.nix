# Docker and Podman.
{lib, ...}: {
  programs.bash.shellAliases = {
    dc = "docker compose";
    dcu = "docker compose up -d";
    dcd = "docker compose down";
    dcr = "docker compose restart";
    dcl = "docker compose logs -f";
    dcps = "docker compose ps";
    dcpull = "docker compose pull";
    dps = "docker ps -a";
    di = "docker images";
    dlogs = "docker logs -f";
    dstats = "docker stats --no-stream";
    lzd = "lazydocker";
    pps = "podman ps -a";
    pi = "podman images";
    plogs = "podman logs -f";
    pex = "podman exec -it";
  };
}
