;;; core-keybindings.el --- Core keybindings -*- lexical-binding: t; -*-

;;; Code:

(require 'editing-xah)
(use-package which-key :init (which-key-mode 1))
(use-package sudo-edit :bind ("s-e" . sudo-edit))

(provide 'core-keybindings)
;;; core-keybindings.el ends here
