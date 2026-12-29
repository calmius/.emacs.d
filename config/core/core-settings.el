;;; core-settings.el --- Core settings -*- lexical-binding: t; -*-

;;; Code:

(let ((bin (expand-file-name "~/.local/bin")))
  (add-to-list 'exec-path bin)
  (unless (member bin (parse-colon-path (getenv "PATH")))
    (setenv "PATH" (concat bin path-separator (getenv "PATH")))))

;; Preserve the existing save policy and keep personal state out of Git.
(dolist (dir '("etc" "var"))
  (make-directory (expand-file-name dir user-emacs-directory) t))
(setq savehist-file (locate-user-emacs-file "var/history")
      recentf-save-file (locate-user-emacs-file "var/recentf")
      recall-save-file (locate-user-emacs-file "var/recall")
      bookmark-default-file (locate-user-emacs-file "etc/bookmarks")
      backup-directory-alist (list (cons "." (locate-user-emacs-file "backups/"))))

(setq make-backup-files nil)
(setq auto-save-default nil)
(defalias 'yes-or-no-p 'y-or-n-p)
(setq confirm-kill-emacs 'y-or-n-p)
;; Enables navigation and editing by subwords.
(global-subword-mode 1)

;; IBuffer default
(setq ibuffer-expert t)
;; Run aliases in shell-command
(setq shell-command-switch "-ic")
;; GNU style indentation
(setq c-default-style "linux"
      c-basic-offset 4)

(setq warning-minimum-level :emergency)

(provide 'core-settings)
;;; core-settings.el ends here
