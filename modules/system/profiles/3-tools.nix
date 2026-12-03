{
  inputs,
  ...
}:
{
  flake.modules.nixos.system-tools = {
    imports = with inputs.self.modules.nixos; [
      system-shell
    ];
  };

  flake.modules.darwin.system-tools = {
    imports = with inputs.self.modules.darwin; [
      system-shell
    ];
  };

  flake.modules.hjem.system-tools =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.hjem; [
        system-shell

        claude-code
        direnv
        eza
        fzf
        lazydocker
        lazygit
        neovim
        tmux
        tmux-tether
        yazi
        zoxide
        nvim-lazygit-navigation
      ];

      packages = with pkgs; [
        curl
        fastfetch
        gitflow
        htop
        jq
        nix-direnv
        ripgrep
        tio
        tldr
        wget

        # dev
        arduino-cli
        bear
        colima
        git-fame
        gitlab-ci-local
        picocom
        python3
        speedtest-cli
      ];
    };
}
