(deftheme mini-hues
  "Neovim mini.hues palette recreated for Emacs.")

(custom-theme-set-faces
 'mini-hues

 ;; ---- Base / text ----
 '(default          ((t (:background "#14161B" :foreground "#E1E1E1"))))
 '(cursor           ((t (:background "#E1E1E1"))))
 '(fringe           ((t (:background "#14161B"))))
 '(region           ((t (:background "#33353B"))))
 '(hl-line          ((t (:background "#1B1E26"))))
 '(highlight        ((t (:background "#33353B"))))
 '(secondary-selection ((t (:background "#2c080a"))))
 '(shadow           ((t (:foreground "#989898"))))
 '(link             ((t (:foreground "#bfe2ff" :underline t))))
 '(link-visited     ((t (:foreground "#ded9ff" :underline t))))
 '(escape-glyph     ((t (:foreground "#fedab8"))))
 '(homoglyph        ((t (:foreground "#fedab8"))))
 '(minibuffer-prompt ((t (:foreground "#bfe2ff"))))
 '(error            ((t (:foreground "#ffd2d0" :weight bold))))
 '(warning          ((t (:foreground "#e3e6b8"))))
 '(success          ((t (:foreground "#c2eed1"))))

 ;; ---- Syntax (font-lock) ----
 '(font-lock-keyword-face       ((t (:foreground "#fcd3f1" :weight bold))))
 '(font-lock-builtin-face       ((t (:foreground "#b3eef1"))))
 '(font-lock-function-name-face ((t (:foreground "#bfe2ff"))))
 '(font-lock-variable-name-face ((t (:foreground "#ded9ff"))))
 '(font-lock-type-face          ((t (:foreground "#e3e6b8"))))
 '(font-lock-constant-face      ((t (:foreground "#fedab8"))))
 '(font-lock-string-face        ((t (:foreground "#c2eed1"))))
 '(font-lock-doc-face           ((t (:foreground "#c2eed1" :slant italic))))
 '(font-lock-comment-face       ((t (:foreground "#bdbdbd" :slant italic))))
 '(font-lock-comment-delimiter-face ((t (:foreground "#989898"))))
 '(font-lock-preprocessor-face  ((t (:foreground "#fedab8"))))
 '(font-lock-negation-char-face ((t (:foreground "#fedab8"))))
 '(font-lock-regexp-grouping-backslash ((t (:foreground "#fcd3f1" :weight bold))))
 '(font-lock-regexp-grouping-construct ((t (:foreground "#fcd3f1" :weight bold))))

 ;; ---- Line numbers ----
 '(line-number            ((t (:foreground "#53565C"))))
 '(line-number-current-line ((t (:foreground "#E1E1E1"))))

 ;; ---- Search / match ----
 '(isearch          ((t (:background "#321a00" :foreground "#E1E1E1"))))
 '(isearch-fail     ((t (:background "#2c080a" :foreground "#ffd2d0"))))
 '(lazy-highlight   ((t (:background "#53565C"))))
 '(match            ((t (:background "#242500" :foreground "#E1E1E1"))))

 ;; ---- Paren ----
 '(show-paren-match   ((t (:background "#002511" :foreground "#c2eed1" :weight bold))))
 '(show-paren-mismatch ((t (:background "#2c080a" :foreground "#ffd2d0" :weight bold))))

 ;; ---- Mode line ----
 '(mode-line           ((t (:background "#33353B" :foreground "#E1E1E1" :box nil))))
 '(mode-line-inactive  ((t (:background "#0b0d12" :foreground "#989898" :box nil))))
 '(mode-line-highlight ((t (:background "#53565C" :box nil))))

 ;; ---- Vertico ----
 '(vertico-current ((t (:background "#17102f" :foreground "#E1E1E1"))))
 '(vertico-group-title ((t (:foreground "#989898" :weight bold))))
 '(vertico-group-separator ((t (:foreground "#53565C"))))

 ;; ---- Marginalia ----
 '(marginalia-documentation ((t (:foreground "#989898"))))
 '(marginalia-file-name     ((t (:foreground "#bdbdbd"))))
 '(marginalia-key           ((t (:foreground "#b3eef1"))))
 '(marginalia-type          ((t (:foreground "#e3e6b8"))))

 ;; ---- Corfu ----
 '(corfu-default     ((t (:background "#33353B" :foreground "#E1E1E1"))))
 '(corfu-current     ((t (:background "#17102f" :foreground "#E1E1E1"))))
 '(corfu-annotations ((t (:foreground "#989898"))))
 '(corfu-separator   ((t (:foreground "#53565C"))))

 ;; ---- Eglot / Flymake (error checking) ----
 '(flymake-error  ((t (:underline (:style wave :color "#ffd2d0")))))
 '(flymake-warning ((t (:underline (:style wave :color "#e3e6b8")))))
 '(flymake-note    ((t (:underline (:style wave :color "#bfe2ff")))))
 '(flymake-end-of-line-diagnostics-face
   ((t (:background "#2c080a" :foreground "#ffd2d0" :weight bold))))

 ;; ---- Dired ----
 '(dired-directory ((t (:foreground "#bfe2ff" :weight bold))))
 '(dired-header    ((t (:foreground "#fcd3f1" :weight bold))))
 '(dired-symlink   ((t (:foreground "#b3eef1"))))
 '(dired-ignored   ((t (:foreground "#53565C"))))

 ;; ---- Which-key ----
 '(which-key-key-description     ((t (:foreground "#fcd3f1"))))
 '(which-key-group-description   ((t (:foreground "#bfe2ff"))))
 '(which-key-command-description ((t (:foreground "#E1E1E1"))))
 '(which-key-separator           ((t (:foreground "#989898"))))

 ;; ---- Evil ----
 '(evil-search-highlight-persist-highlight ((t (:background "#242500"))))
 )

(custom-theme-set-variables
 'mini-hues
 '(ansi-color-names-vector
   ["#14161B" "#ffd2d0" "#c2eed1" "#e3e6b8"
    "#bfe2ff" "#fcd3f1" "#b3eef1" "#E1E1E1"]))

(provide-theme 'mini-hues)
