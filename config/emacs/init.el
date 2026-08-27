(setq Package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("elpa" . "https://elpa.gnu.org/packages/")))

;;; Bootstrap use-package
(package-initialize)

(setq use-package-always-ensure t)
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(eval-when-compile (require 'use-package))

(defun my/toggle-window-fullscreen ()
  "Toggle current window between full-frame and its saved split."
  (interactive)
  (if (get-register ?f)
      (progn
        (set-window-configuration (get-register ?f))
        (set-register ?f nil))
    (set-register ?f (current-window-configuration))
    (delete-other-windows)))

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(column-number-mode 1)
(show-paren-mode 1)
(setq ring-bell-function #'ignore) 

(set-face-attribute 'default nil :font "Berkeley Mono" :height 140)
(dolist (font '("JetBrainsMono Nerd Font"))
  (set-fontset-font t '(#xe000 . #xf8ff)   (font-spec :family font))
  (set-fontset-font t '(#xf0000 . #xffffd) (font-spec :family font)))

(add-to-list 'custom-theme-load-path
             (expand-file-name "themes" user-emacs-directory))
(load-theme 'mini-hues t)

(use-package evil-commentary
  :after evil
  :config
  (evil-commentary-mode))

;; (use-package modus-themes
;;   :config
;;   (modus-themes-load-theme 'modus-operandi-tinted))

(use-package undo-fu)

;;; Vim Bindings
(use-package evil
  :demand t
  :bind (("<escape>" . keyboard-escape-quit))
  :init
  ;; allows for usin cgn
  ;; (setq evil-search-module 'evil-search)
  (setq evil-want-keybinding nil)
  ;; no vim insert bindings
  (setq evil-undo-system 'undo-fu)
  :config
  (evil-mode 1))

;;; Vim Bindings Everywhere else

(use-package evil-collection
 :after evil
 :config
 (setq evil-want-integration t)
 (evil-collection-init))

(use-package display-line-numbers
  :config
  (setq display-line-numbers-type 'relative)
  (global-display-line-numbers-mode))

(use-package which-key
  :init (which-key-mode)
  :diminish which-key-mode
  :config
  (setq which-key-idle-delay 0.3))

(use-package vertico
  :config
  (vertico-mode))

;;; Completion enhancements (orderless + marginalia + consult)
(use-package orderless
  :config
  (setq completion-styles '(orderless basic)
	completion-category-overrides '(file (styles basic-remote))))

(use-package marginalia
  :config
  (marginalia-mode))

(use-package consult
  :config
  (consult-customize consult-ripgrep :preview-key nil)
  (setq consult-project-root-function #'project-root))

;;; In-buffer autocomplete 
(use-package corfu
  :custom
  (corfu-cycle t)
  (corfu-auto t)
  :init
  (global-corfu-mode)
  :config
  (setq tab-always-indent 'complete)
  (keymap-set corfu-map "C-y" #'corfu-insert))

(use-package nix-ts-mode
  :ensure t
  :mode "\\.nix\\'")

;;; Syntax highlighting (built-in treesit, no packages)
(use-package treesit-auto
  :demand t
  :custom
  (treesit-auto-install t)          ; auto-install missing grammars at first use
  :config
  (setq major-mode-remap-alist nil) ; clear your manual list; treesit-auto manages it
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode))

;;; LSP (built-in eglot) + error checking (built-in flymake)
(use-package eglot
  :hook ((rust-ts-mode go-ts-mode c-ts-mode c++-ts-mode lua-ts-mode
           js-ts-mode typescript-ts-mode
           html-ts-mode css-ts-mode json-ts-mode) . eglot-ensure)
:bind
(:map evil-normal-state-map
  ("gd"      . eglot-find-definition)
  ("gi"      . xref-find-implementations)
  ("K"       . eglot-hover)
  ("SPC vws" . xref-find-apropos)
  ("SPC vq"  . flymake-show-buffer-diagnostics)
  ("SPC va"  . eglot-code-actions)
  ("SPC vrr" . xref-find-references)
  ("SPC vrn" . eglot-rename)
  ("SPC fm"  . eglot-format-buffer)
  :map evil-insert-state-map
  ("C-h"     . eglot-signature-request))
  :config
  (add-to-list 'eglot-server-programs '(typescript-ts-mode . ("typescript-language-server" "--stdio")))
  (add-to-list 'eglot-server-programs '(js-ts-mode . ("typescript-language-server" "--stdio")))
  (add-to-list 'eglot-server-programs '(html-ts-mode . ("vscode-html-language-server" "--stdio")))
  (add-to-list 'eglot-server-programs '(css-ts-mode . ("vscode-css-language-server" "--stdio")))
  (add-to-list 'eglot-server-programs '(json-ts-mode . ("vscode-json-language-server" "--stdio"))))

;;; Fuzzy file/search keybindings (evil)
(bind-key "C-p" #'project-find-file evil-normal-state-map)
(bind-key "C-s" #'consult-ripgrep evil-normal-state-map)
(bind-key "SPC p l" #'consult-line evil-normal-state-map)
(bind-key "SPC p b" #'consult-buffer evil-normal-state-map)
(bind-key "SPC p p" #'project-switch-project evil-normal-state-map)
(bind-key "SPC p v" #'dired-jump         evil-normal-state-map)
(bind-key "SPC z z" #'my/toggle-window-fullscreen evil-normal-state-map)

(use-package vterm
  :ensure t
  :config
  (defun my/vterm-new ()
    "Spawn a brand-new vterm session each time."
    (interactive)
    (vterm t))                    ; t = non-nil prefix arg => new buffer
  :bind (:map evil-normal-state-map
         ("SPC m t" . my/vterm-new)
         :map vterm-mode-map
         ("C-S-c" . kill-ring-save)
         ("C-S-p" . yank)))

(use-package vterm-toggle
  :after vterm
  :bind (:map evil-normal-state-map
         ("C-t" . vterm-toggle))
  :config
  (setq vterm-toggle-fullscreen-p nil))

(use-package magit
  :ensure t
  :after evil
  :config
  (evil-collection-magit-setup)
  :bind (:map evil-normal-state-map
         ("SPC g s" . magit-status)
         ("SPC g m" . magit-blame)))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("01a9797244146bbae39b18ef37e6f2ca5bebded90d9fe3a2f342a9e863aaa4fd"
     default))
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
