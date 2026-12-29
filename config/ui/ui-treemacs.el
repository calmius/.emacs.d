;;; ui-treemacs.el --- Ui treemacs -*- lexical-binding: t; -*-

;;; Code:

(use-package treemacs
  :ensure t
  :config
  (setq treemacs-width 40
        treemacs-file-follow-delay 0.05
        treemacs-follow-after-init t
	treemacs-indentation 3)

  (treemacs-follow-mode 1)
  (treemacs-project-follow-mode 1))

(with-eval-after-load 'treemacs
  (setq treemacs-indent-guide-style 'line)
  (treemacs-indent-guide-mode 1))

(provide 'ui-treemacs)
;;; ui-treemacs.el ends here
