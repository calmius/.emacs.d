;;; editing-consult.el --- Editing consult -*- lexical-binding: t; -*-

;;; Code:

(use-package consult)

(use-package embark
  :ensure t)

(defun my/consult-ripgrep-export ()
  (interactive)
  (consult-ripgrep)
  (embark-export))

;; rg in current dir
(defun my/rd ()
  (interactive)
  (let ((dir (read-directory-name "Search directory: ")))
    (consult-ripgrep dir)))

;; Open consult search in separate buffer
(with-eval-after-load 'consult
  (define-key minibuffer-local-map
    (kbd "C-c o") #'embark-export))
(with-eval-after-load 'embark
  (define-key embark-general-map (kbd "RET") #'embark-dwim))

(provide 'editing-consult)
;;; editing-consult.el ends here
