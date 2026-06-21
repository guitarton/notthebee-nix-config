{ lib, inputs, ... }:
{
  age.secrets.wireguardPrivateKeyAlison = lib.mkDefault {
    owner = "systemd-network";
    file = "${inputs.secrets}/wireguardPrivateKeyAlison.age";
  };
  age.secrets.grafanaSecretKeyFile = lib.mkDefault {
    owner = "grafana";
    file = "${inputs.secrets}/grafanaSecretKeyAlison.age";
  };
}
