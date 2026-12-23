{
  environment.sessionVariables = {
    SYSTEMD_TINT_BACKGROUND = "false";
    SYSTEMD_RUN_SHELL_PROMPT_PREFIX = "";
    SYSTEMD_EMOJI = "0";
  };

  security = {
    sudo.enable = false;
    polkit = {
      enable = true;
      settings.Polkitd.ExpirationSeconds = 300;
    };

    run0 = {
      enable = true;
      sudo-shim.enable = true;
      persistentAuth.enable = true;
    };
  };
}
