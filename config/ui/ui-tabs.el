;;; ui-tabs.el --- Ui tabs -*- lexical-binding: t; -*-

;;; Code:

(require 'editing-xah)

;; Show tabs above editing windows.
(global-tab-line-mode 1)

;; Keep tabs out of sidebars and utility buffers.
(setq tab-line-exclude-modes
      '(completion-list-mode
        treemacs-mode
        help-mode
        special-mode
        dired-mode
        minibuffer-mode))

;; Use buffer names as tab labels.
(setq tab-line-tab-name-function
      (lambda (buffer &optional _buffers)
        (buffer-name buffer)))

;; Show a close button only on the selected tab.
(setq tab-line-close-button-show 'selected)

;; Use a small separator between tabs.
(setq tab-line-separator " ")

(with-eval-after-load 'tab-line
  (define-key xah-fly-command-map
              (kbd "M-i")
              #'tab-line-switch-to-next-tab)

  (define-key xah-fly-command-map
              (kbd "M-n")
              #'tab-line-switch-to-prev-tab))

(require 'tab-plus)
(tab-plus-mode 1)

(set-window-parameter nil 'tab-line-group "Project")

(provide 'ui-tabs)
;;; ui-tabs.el ends here
