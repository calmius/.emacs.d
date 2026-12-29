;;; programming-eglot.el --- Programming eglot -*- lexical-binding: t; -*-

;;; Code:

(use-package eglot
  :hook
  ((python-mode . eglot-ensure)
   (go-mode . eglot-ensure)
   (nginx-mode . eglot-ensure)
   (my-ansible-yaml-mode . eglot-ensure))

  :config

  ;; Python
  (add-to-list 'eglot-server-programs
               `(python-mode
                 . ,(eglot-alternatives '("jedi-language-server" "pylsp"))))

  ;; Other
  (add-to-list 'eglot-server-programs `(nginx-mode . ("nginx-language-server")))
  (add-to-list 'eglot-server-programs
               '(((my-ansible-yaml-mode :language-id "ansible"))
                 . ("ansible-language-server" "--stdio"))))

;; Golang
(setq-default eglot-workspace-configuration
	      '((:gopls .
			((staticcheck . t)
			 (matcher . "CaseSensitive")))))

(use-package eldoc-box
  :hook ((prog-mode . eldoc-box-hover-mode)
         (prog-mode . eldoc-box-hover-at-point-mode)))

(provide 'programming-eglot)
;;; programming-eglot.el ends here
