(set-frame-parameter nil 'internal-border-width 5)
(set-frame-parameter nil 'alpha-background 90)

;; Hide title bar in DE
(add-to-list 'default-frame-alist '(undecorated . t))
(set-fringe-mode 0)
(blink-cursor-mode 0)

;; Column indicator
(setq-default display-fill-column-indicator-column 80)
(add-hook 'prog-mode-hook #'display-fill-column-indicator-mode)

;; Themes
(use-package autothemer)
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes")
(use-package modus-themes)
(use-package doom-themes
  :ensure t
  :config
  (load-theme 'doom-tomorrow-night t))
(use-package poet-theme)

(set-face-attribute 'default nil :height 170)

(with-eval-after-load 'treemacs
  (add-hook 'treemacs-mode-hook
            (lambda ()
              (face-remap-add-relative 'default :height 110))))

;; (set-face-attribute 'default nil :family "Ubuntu Mono" :height 150)
;; (set-face-attribute 'fixed-pitch nil :family "Ubuntu Mono")
;; (set-face-attribute 'variable-pitch nil :family "Ubuntu Mono")

;; (set-face-attribute 'default nil
;;                     :family "Comic True Mono"
;;                     :height 170
;;                     :weight 'normal)

;; (set-face-attribute 'fixed-pitch nil
;;                     :family "Comic True Mono"
;;                     :height 170
;;                     :weight 'normal)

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
