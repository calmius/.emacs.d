;;; editing-text.el --- Editing text -*- lexical-binding: t; -*-

;;; Code:

;; Center text in all file buffers
(use-package olivetti
  :ensure t
  :custom
  (olivetti-body-width 0.60)
  :hook
  (find-file . olivetti-mode))

(use-package markdown-mode
  :ensure t
  :mode ("\\.md\\'" . gfm-mode)
  :custom
  (markdown-hide-markup nil)
  (markdown-header-scaling t)
  (markdown-table-align-p t)
  (markdown-fontify-code-blocks-natively t))

(provide 'editing-text)
;;; editing-text.el ends here
