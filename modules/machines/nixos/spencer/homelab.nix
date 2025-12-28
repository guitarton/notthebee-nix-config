{ config, lib, ... }:
{
  networking.hosts =
    let
      spencerAddress = lib.removeSuffix "/24" config.homelab.networks.external.spencer.v4.address;
    in
    {
      "${spencerAddress}" = [
        config.homelab.services.forgejo.url
        config.homelab.services.forgejo-runner.atticUrl
      ];
    };
  homelab = {
    baseDomain = "notthebe.ee";
    cloudflare.dnsCredentialsFile = config.age.secrets.cloudflareDnsApiCredentialsNotthebee.path;
    services = {
      enable = true;
      forgejo-runner = {
        enable = true;
        forgejoUrl = config.homelab.services.forgejo.url;
        tokenFile = config.age.secrets.forgejoRunnerTokenSpencer.path;
        atticTokenFile = config.age.secrets.atticTokenSpencer.path;
      };
      forgejo.enable = true;
      matrix = {
        registrationSecretFile = config.age.secrets.matrixRegistrationSecret.path;
        enable = true;
      };
      plausible = {
        enable = true;
        secretKeybaseFile = config.age.secrets.plausibleSecretKeybaseFile.path;
      };
    };
  };
}
