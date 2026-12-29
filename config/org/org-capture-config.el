;;; org-capture-config.el --- Org capture config -*- lexical-binding: t; -*-

;;; Code:

;; Capture templates
(setq org-capture-templates
      `(("i" "Inbox" entry  (file "inbox.org")
         ,(concat "* TODO %?\n"
                  "/Entered on/ %U"))
        ("m" "Meeting" entry  (file+headline "agenda.org" "Future")
         ,(concat "* %?\n"
                  "<%<%Y-%m-%d %a %H:00>>"))))

;; Capture "Inbox" entry right way "C-c i"
(defun org-capture-inbox ()
  (interactive)
  (call-interactively 'org-store-link)
  (org-capture nil "i"))
(define-key global-map (kbd "C-c i") 'org-capture-inbox)

(provide 'org-capture-config)
;;; org-capture-config.el ends here
