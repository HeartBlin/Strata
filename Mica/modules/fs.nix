let
  osDisk = "/dev/disk/by-id/nvme-INTEL_SSDPEKNU512GZ_BTKA20450EZM512A";
  dataDisk = "/dev/disk/by-id/ata-KINGSTON_SKC600512G_50026B7784CD5F58";
in {
  fileSystems = {
    "/boot" = {
      device = "${osDisk}-part1";
      fsType = "vfat";
      options = [ "umask=0077" ];
    };

    "/" = {
      device = "${osDisk}-part2";
      fsType = "btrfs";
      options = [ "compress=zstd" "noatime" "subvol=/root" ];
    };

    "/home" = {
      device = "${osDisk}-part2";
      fsType = "btrfs";
      options = [ "compress=zstd" "noatime" "subvol=/home" ];
    };

    "/nix" = {
      device = "${osDisk}-part2";
      fsType = "btrfs";
      options = [ "compress=zstd" "noatime" "subvol=/nix" ];
    };

    "/var/log" = {
      device = "${osDisk}-part2";
      fsType = "btrfs";
      options = [ "compress=zstd" "noatime" "subvol=/log" ];
    };

    "/state" = {
      device = "${osDisk}-part2";
      fsType = "btrfs";
      options = [ "compress=zstd" "noatime" "subvol=/state" ];
    };

    "/data/vaultwarden" = {
      device = "${dataDisk}-part1";
      fsType = "btrfs";
      options = [ "compress=zstd" "noatime" "subvol=/vaultwarden" ];
    };

    "/data/files" = {
      device = "${dataDisk}-part1";
      fsType = "btrfs";
      options = [ "compress=zstd" "noatime" "subvol=/files" ];
    };
  };
}
