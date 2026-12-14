;;; -*- lexical-binding: t -*-
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(safe-local-variable-values
   '((eval setq-local eglot-workspace-configuration
      `(:nixd
        (:options
         (:nixos
          (:expr
           ,(concat
             "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.\""
             (system-name) "\".options")))
         :nixpkgs
         (:expr
          "import (builtins.getFlake (builtins.toString ./.)).inputs.nixpkgs { }"))))
     (org-latex-classes
      ("infthesis"
       "\\documentclass{infthesis}\12[NO-DEFAULT-PACKAGES]\12[EXTRA]"
       ("\\chapter{%s}" . "\\chapter*{%s}") ("\\section{%s}" . "\\section*{%s}")
       ("\\subsection{%s}" . "\\subsection*{%s}")
       ("\\subsubsection{%s}" . "\\subsubsection*{%s}")
       ("\\subsubsubsection{%s}" . "\\subsubsubsection*{%s}"))))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
