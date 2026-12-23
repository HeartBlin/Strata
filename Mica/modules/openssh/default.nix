{
  services.openssh = {
    enable = true;
    openFirewall = true;
    hostKeys = [
      {
        path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
        type = "mldsa44-ed25519";
      }
    ];

    settings = {
      HostKeyAlgorithms = "ssh-mldsa44-ed25519";
      PubkeyAcceptedAlgorithms = "ssh-mldsa44-ed25519";
      KexAlgorithms = [ "mlkem768x25519-sha256" ];
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowAgentForwarding = false;
      AllowTcpForwarding = "no";
      X11Forwarding = false;
      PrintLastLog = false;
    };
  };

  users.users.heartblin.openssh.authorizedKeys.keys = [
    (builtins.readFile ./Basalt.pub)
  ];
}
