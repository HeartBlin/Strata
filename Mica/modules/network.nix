{
  networking = {
    networkmanager.enable = false;
    useNetworkd = true;
    nftables.enable = true;
    firewall.enable = true;
  };

  services.resolved.enable = true;
  systemd.network = {
    enable = true;
    networks."10-lan" = {
      matchConfig.Name = "enp3s0";
      dhcpV4Config.ClientIdentifier = "mac";
      networkConfig = {
        DHCP = "ipv4";
        IPv6AcceptRA = true;
      };
    };
  };
}
