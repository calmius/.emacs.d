;;; org-roam-config.el --- Org roam config -*- lexical-binding: t; -*-

;;; Code:

(use-package org-roam
  :custom
  (org-roam-directory (expand-file-name "~/Documents/org/org-roam"))
  (org-roam-completion-everywhere t)
  :config
  (org-roam-setup))

(use-package org-roam-ui)

(provide 'org-roam-config)
;;; org-roam-config.el ends here
