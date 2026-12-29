;;; programming-terraform.el --- Programming terraform -*- lexical-binding: t; -*-

;;; Code:

(use-package terraform-mode
  :defer t
  :custom
  (terraform-indent-level 2)
  (terraform-format-on-save t)

  :config
  (defun my-terraform-mode-init ()
    (setq-local indent-tabs-mode nil)
    (setq-local tab-width 2))

  (add-hook 'terraform-mode-hook #'my-terraform-mode-init))

(provide 'programming-terraform)
;;; programming-terraform.el ends here
