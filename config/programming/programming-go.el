;;; programming-go.el --- Programming go -*- lexical-binding: t; -*-

;;; Code:

(use-package go-mode
  :hook ((go-mode . company-mode)
         (go-mode . my-go-format-on-save))
  :bind (:map go-mode-map
              ("C-c d" . godoc-at-point)
              ("<f5>" . gofmt))
  :config
  (setq gofmt-command "goimports")
  (defun my-go-format-on-save ()
    (add-hook 'before-save-hook #'gofmt-before-save nil t)))

(provide 'programming-go)
;;; programming-go.el ends here
