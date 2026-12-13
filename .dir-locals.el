((nil . ((eglot-workspace-configuration
          . (:nixd
             (:options
              (:home-manager
               (:expr
                "(builtins.getFlake (builtins.toString ./.)).homeConfigurations.vasilysterekhov.options")
               :nixos (:expr "{ }"))
              :nixpkgs (:expr "import (builtins.getFlake (builtins.toString ./.)).inputs.nixpkgs { }")))))))
