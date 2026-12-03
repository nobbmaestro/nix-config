{
  inputs,
  ...
}:
let
  username = "norbertbatiuk";
in
{
  flake.modules.darwin."${username}" =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.darwin; [ ];

      hjem.users."${username}" = {
        directory = "/Users/${username}";
        imports = [
          inputs.self.modules.hjem."${username}"
          inputs.self.modules.hjem.system-desktop-darwin
        ];
      };

      users.users."${username}" = {
        name = "${username}";
        shell = pkgs.zsh;
        uid = 501;
      };
    };

  flake.modules.nixos."${username}" =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.nixos; [ ];

      hjem.users."${username}" = {
        directory = "/home/${username}";
        imports = [
          inputs.self.modules.hjem."${username}"
          inputs.self.modules.hjem.system-desktop-nixos
        ];
      };

      users.users."${username}" = {
        isNormalUser = true;
        description = "Norbert Batiuk";
        shell = pkgs.zsh;
        extraGroups = [
          "networkmanager"
          "wheel"
          "wireshark"
        ];
      };
    };

  flake.modules.hjem."${username}" =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.hjem; [
        system-tools
      ];

      packages = [
        (inputs.self.lib.mkGit pkgs {
          settings.user = {
            name = "Norbert Batiuk";
            email = "norbert@batiuk.se";
          };
        })
      ];
    };
}
