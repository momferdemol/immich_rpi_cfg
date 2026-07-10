{ pkgs, config, ... }:

{
  # devenv debug mode
  devenv.debug = false;

  # environment variables
  env.GREET = "---->> hello! ready to code?";

  # cross-shell prompt
  starship.enable = true;

  # language support
  languages.javascript = {
    enable = true;
    npm.enable = true;
    npm.install.enable = true;
    package = pkgs.nodejs_22;
  };

  # hello script
  scripts.hello.exec = "echo $GREET";

  # enter devenv shell
  enterShell = ''
    echo
    hello
    echo
  '';

  # See full devenv reference at https://devenv.sh/reference/options/
}
