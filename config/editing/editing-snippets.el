;;; editing-snippets.el --- Editing snippets -*- lexical-binding: t; -*-

;;; Code:

(use-package yasnippet
  :ensure t
  :hook ((go-mode . yas-minor-mode)
         (go-ts-mode . yas-minor-mode))
  :config
  (dolist (mode '(go-mode go-ts-mode))
    (yas-define-snippets
     mode
     '(("iferr"
        "if err != nil {\n    ${1:log.Fatal(err)}\n}$0"
        "Go error handling")

       ("pln"
        "fmt.Println($0)"
        "fmt.Println")

       ("init"
	"package main\n\nfunc main() {\n    $0\n}"
	"Initialize Go file")

       ("pf"
        "fmt.Printf(\"$0\", )"
        "fmt.Printf")))))

(provide 'editing-snippets)
;;; editing-snippets.el ends here
