(set-frame-parameter nil 'internal-border-width 5)
(set-frame-parameter nil 'alpha-background 98)

;; Hide title bar in DE
(add-to-list 'default-frame-alist '(undecorated . t))
(set-fringe-mode 0)
(blink-cursor-mode 0)

;; Column indicator
(setq-default display-fill-column-indicator-column 80)
(add-hook 'prog-mode-hook #'display-fill-column-indicator-mode)

;; Themes
(use-package autothemer)
;; (add-to-list 'custom-theme-load-path "~/.emacs.d/themes")

(use-package modus-themes)
(use-package doom-themes
  :ensure t
  :config
  (load-theme 'doom-plain-dark t))
(use-package poet-theme)

;; (set-face-attribute 'default nil :family "JetBrainsMono")
;; (set-face-attribute 'fixed-pitch nil :family "JetBrainsMono")
;; (set-face-attribute 'variable-pitch nil :family "JetBrainsMono")

;; (with-eval-after-load 'treemacs
;;   (dolist (face '(treemacs-root-face
;;                   treemacs-directory-face
;;                   treemacs-file-face))
;;     (set-face-attribute face nil
;;                         :family "JetBrains Mono"
;;                         :height 80)))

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


;; ;; Olivetti mode
;; (use-package olivetti
;;   :ensure t
;;   :custom
;;   (olivetti-body-width 120))

;; (define-globalized-minor-mode olivetti-global-mode
;;   olivetti-mode
;;   (lambda ()
;;     (unless (or (minibufferp)
;;                 (derived-mode-p 'treemacs-mode))
;;       (olivetti-mode 1))))

;; (olivetti-global-mode 1)

;; ;; Org mode
;; (add-hook 'org-mode-hook #'olivetti-mode)
;; (add-hook 'org-agenda-mode-hook #'olivetti-mode)

;; ;; Use the whole window
;; (add-hook 'org-capture-mode-hook #'delete-other-windows)
;; (add-hook 'org-agenda-mode-hook #'delete-other-windows)


;; Org mode settings
(custom-set-faces
 '(org-level-1 ((t (:height 1.2))))
 '(org-level-2 ((t (:height 1.15))))
 '(org-level-3 ((t (:height 1.1))))
 '(org-level-4 ((t (:height 1.05))))
 '(org-document-title ((t (:height 1.3)))))

(provide 'lib-theme)
