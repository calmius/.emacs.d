;;; core-packages.el --- Core packages -*- lexical-binding: t; -*-

;;; Code:

(require 'use-package)

(setq package-archive-priorities '(("gnu" . 10)
                                   ("melpa" . 5))
      package-archives '(("gnu" . "https://elpa.gnu.org/packages/")
                         ("melpa" . "https://melpa.org/packages/")))

(package-initialize)
(setq use-package-always-ensure t)

(provide 'core-packages)
;;; core-packages.el ends here
