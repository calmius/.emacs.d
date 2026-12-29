;;; tools-latex.el --- Tools latex -*- lexical-binding: t; -*-

;;; Code:

(use-package auctex
  :ensure t
  :defer t
  :hook (LaTeX-mode .
                    (lambda ()
                      (push (list 'output-pdf "Zathura")
                            TeX-view-program-selection))))

(provide 'tools-latex)
;;; tools-latex.el ends here
