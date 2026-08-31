{ ... }:
{
  flake.modules.homeManager.lazygit =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.delta
      ];
      programs.lazygit = {
        enable = true;
        settings = {
          git = {
            diffRenderers = [
              {
                colorArgs = "always";
                command = "delta --dark --paging=never";
              }
            ];
          };
        };
      };
      programs.zsh.shellAliases = {
        "lg" = "lazygit";
      };
    };
}
