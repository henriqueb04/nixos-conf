{
  flake.modules.homeManager.foot =
    { ... }:
    {
      programs.foot = {
        enable = true;
        settings = {
          main = {
            pad = "7x7";
          };
          bell = {
            system = "no";
          };
        };
      };
    };
}
