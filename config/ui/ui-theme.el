;;; ui-theme.el --- Ui theme -*- lexical-binding: t; -*-

;;; Code:

(set-frame-parameter nil 'internal-border-width 5)
(set-frame-parameter nil 'alpha-background 95)

;; Hide title bar in DE
(add-to-list 'default-frame-alist '(undecorated . t))
(set-fringe-mode 0)
(blink-cursor-mode 0)

;; Column indicator
(setq-default display-fill-column-indicator-column 80)
(add-hook 'prog-mode-hook #'display-fill-column-indicator-mode)

;; Themes
(use-package autothemer)
(add-to-list 'custom-theme-load-path (locate-user-emacs-file "themes/"))

(use-package modus-themes)
(use-package doom-themes
  :ensure t
  :config
  (load-theme 'doom-tomorrow-night t))
(use-package poet-theme)

(with-eval-after-load 'treemacs
  ;; Use simple text-based icons instead of PNG images
  (setq treemacs-no-png-images t)
  (treemacs-load-theme "Default"))

(use-package treemacs-nerd-icons
  :ensure t
  :after treemacs
  :config
  (treemacs-nerd-icons-config))

;; Global font
(set-face-attribute 'default nil
                    :family "JetBrains Mono"
                    :height 130)

(set-face-attribute 'fixed-pitch nil
                    :family "JetBrains Mono")

(set-face-attribute 'variable-pitch nil
                    :family "JetBrains Mono")

;; Treemacs font sizes
(with-eval-after-load 'treemacs

  ;; Project names: 120
  (set-face-attribute 'treemacs-root-face nil :height 120))

(custom-set-faces
 '(org-level-1 ((t (:height 1.2))))
 '(org-level-2 ((t (:height 1.15))))
 '(org-level-3 ((t (:height 1.1))))
 '(org-level-4 ((t (:height 1.05))))
 '(org-document-title ((t (:height 1.3)))))

(provide 'ui-theme)
;;; ui-theme.el ends here
