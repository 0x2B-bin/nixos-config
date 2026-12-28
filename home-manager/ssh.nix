{
  tags = [ "core" ];
  module =
    { osConfig, ... }:
    {
      config = {
        home.file.".ssh/config".text = ''
          Host github.com
            User git
            IdentityFile ~/.ssh/keys/github_rsa

          Host gitlab.com
            User git
            IdentityFile ~/.ssh/keys/gitlab_rsa

          Host codeberg.org
            User git
            IdentityFile ~/.ssh/keys/codeberg
          
          Host git.0x2b.dev
            User forgejo
            IdentityFile ~/.ssh/keys/git.0x2b.dev

          Host acheron
            User ${osConfig.settings.username}
            IdentityFile ~/.ssh/keys/acheron_id_rsa
            Port 6060

          Host yorha
            User ${osConfig.settings.username}
            IdentityFile ~/.ssh/keys/yorha

          Host oracle
            User ${osConfig.settings.username}
            IdentityFile ~/.ssh/keys/oracle

          Host tailless
            User ${osConfig.settings.username}
            IdentityFile ~/.ssh/keys/tailless

          Host limbus
            User ${osConfig.settings.username}
            IdentityFile ~/.ssh/keys/limbus

          Host nazuna
            User ${osConfig.settings.username}
            IdentityFile ~/.ssh/keys/nazuna

          Host eve
            User ${osConfig.settings.username}
            IdentityFile ~/.ssh/keys/eve

          Host angela
            User ${osConfig.settings.username}
            IdentityFile ~/.ssh/keys/angela
        '';
      };
    };
}
