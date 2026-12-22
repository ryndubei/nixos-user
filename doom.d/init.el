;;; $DOOMDIR/init.el -*- lexical-binding: t; -*-

;; This file controls what Doom modules are enabled and what order they load
;; in. Remember to run 'doom sync' after modifying it!

(doom!
       :completion
       (corfu +orderless)
       vertico

       :ui
       doom
       dashboard
       hl-todo
       ligatures
       modeline
       ophints
       (popup +defaults)
       smooth-scroll
       (vc-gutter +pretty)
       zen

       :editor
       (evil +everywhere)
       file-templates
       fold
       (format +lsp)
       snippets
       (whitespace +guess +trim)
       parinfer

       :emacs
       (dired +dirvish +icons)
       electric
       tramp
       undo

       :email
       (mu4e +mbsync)

       :term
       (ghostel +everywhere)

       :checkers
       grammar
       (spell +aspell +flyspell)
       syntax

       :tools
       direnv
       (eval +overlay)
       lookup
       (lsp +eglot)
       (magit +forge)
       pdf
       tree-sitter

       :os
       (:if (featurep :system 'macos) macos)  ; improve compatibility with macOS

       :lang
       (agda +local +tree-sitter)
       (cc +lsp +tree-sitter)
       emacs-lisp
       (haskell +lsp)
       (javascript +lsp +tree-sitter)
       (java +lsp)
       (scala +tree-sitter +lsp)
       markdown
       (latex +cdlatex +fold +lsp)
       (nix +lsp +tree-sitter)
       (org +dragndrop +noter +pretty +roam)
       (sh +fish)
       (web +lsp)

       :config
       (default +bindings +smartparens)
       ;; note: this module does nothing on nix-doom-emacs-unstraightened,
       ;; see the README of https://github.com/marienz/nix-doom-emacs-unstraightened
       ;; so literate is enabled only for compatibility
       literate)
