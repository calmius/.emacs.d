;;; programming-common.el --- Programming common -*- lexical-binding: t; -*-

;;; Code:

(use-package flycheck :defer t)
(use-package lua-mode :defer t)
(use-package dockerfile-mode :defer t)

;; nginx-mode already recognizes nginx.conf and /nginx/*.conf.
(use-package nginx-mode
  :mode ("/nginx/sites-\\(?:available\\|enabled\\)/[^/]+\\'" . nginx-mode)
  :hook (nginx-mode . company-mode))

(defun my-yaml-setup ()
  (setq-local indent-tabs-mode nil tab-width 2)
  (company-mode 1)
  (whitespace-mode 1)
  (when (bound-and-true-p company-box-mode)
    (company-box-mode -1))
  (setq-local company-frontends
              '(company-pseudo-tooltip-frontend company-echo-metadata-frontend)))

(use-package yaml-mode
  :bind (:map yaml-mode-map ("C-c SPC" . company-manual-begin))
  :hook (yaml-mode . my-yaml-setup)
  :custom (yaml-indent-offset 2))

(use-package dtrt-indent
  :ensure t
  :commands (dtrt-indent-global-mode
             dtrt-indent-mode
             dtrt-indent-adapt
             dtrt-indent-undo
             dtrt-indent-diagnosis
             dtrt-indent-highlight)
  :config
  (dtrt-indent-global-mode))

(use-package indent-bars
  :hook ((yaml-mode . indent-bars-mode)
         (yaml-ts-mode . indent-bars-mode)
         (python-mode . indent-bars-mode)
         (python-ts-mode . indent-bars-mode))
  :custom
  (indent-bars-prefer-character t))
(use-package rainbow-mode :defer t)
(use-package rainbow-delimiters :hook (prog-mode . rainbow-delimiters-mode))

(provide 'programming-common)
;;; programming-common.el ends here
