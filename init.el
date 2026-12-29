;;; init.el --- Personal configuration -*- lexical-binding: t; -*-

(dolist (dir '("lisp" "config/core" "config/ui" "config/editing"
               "config/programming" "config/org" "config/tools"))
  (add-to-list 'load-path (expand-file-name dir user-emacs-directory)))

(require 'core-packages)
(require 'core-settings)
(require 'core-performance)

;; Preserve the order of theme, modeline and modal keymap initialization.
(require 'ui-dashboard)
(require 'ui-icons)
(require 'ui-modeline)
(require 'ui-theme)
(require 'ui-treemacs)
(require 'core-keybindings)

(require 'org-settings)
(require 'org-gtd-config)
(require 'org-capture-config)
(require 'org-roam-config)

(require 'programming-go)
(require 'programming-python)
(require 'programming-eglot)
(require 'editing-company)
(require 'editing-snippets)
(require 'programming-common)
(require 'programming-ansible)
(require 'programming-terraform)

(require 'tools-git)
(require 'tools-latex)
(require 'tools-recall)
(require 'editing-completion)
(require 'editing-consult)
(require 'tools-compile)
(require 'tools-dired)
(require 'tools-browser)
(require 'ui-tabs)
(require 'editing-text)

(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file 'noerror 'nomessage)

;;; init.el ends here
