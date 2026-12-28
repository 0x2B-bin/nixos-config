{
  tags = [ "core" ];
  module = {

    config = {
      programs.git = {
        enable = true;

        settings = {
          user = {
            email = "git@0x2b.dev";
            name = "0x2B";
          };

          alias = {
            st = "status";
            ll = "log --oneline";
            cm = "commit -m";
            pl = "pull";
            ph = "push";
          };
        };
      };
    };
  };
}
