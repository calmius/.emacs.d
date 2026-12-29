;;; programming-ansible.el --- Programming ansible -*- lexical-binding: t; -*-

;;; Code:

(use-package ansible
  :commands ansible-mode
  :config
  (set-face-attribute 'ansible-task-label-face nil
                      :foreground 'unspecified :weight 'normal))
(use-package ansible-doc :commands ansible-doc-mode)

(define-derived-mode my-ansible-yaml-mode yaml-mode "Ansible YAML"
  "Edit a playbook or role with the usual YAML keys and Ansible tooling."
  (ansible-mode 1)
  (ansible-doc-mode 1))

(defun my-ansible-file-p ()
  "Recognize playbooks and standard role paths before generic YAML detection."
  (and buffer-file-name
       (string-match-p "\\.ya?ml\\'" buffer-file-name)
       (or (string-match-p
            "/\\(?:playbooks?\\|group_vars\\|host_vars\\|roles/[^/]+/\\(?:tasks\\|handlers\\|vars\\|defaults\\|meta\\)\\)/"
            buffer-file-name)
           (string-match-p "/\\(?:site\\|playbook\\|ansible\\)\\.ya?ml\\'" buffer-file-name)
           (save-excursion
             (goto-char (point-min))
             (re-search-forward
              "^[ \t]*\\(?:-[ \t]+\\)?\\(?:hosts\\|ansible\\.builtin\\.[[:alnum:]_]+\\|import_playbook\\):"
              (min (point-max) (+ (point-min) 8192)) t))
           (and (not (file-remote-p buffer-file-name))
                (locate-dominating-file buffer-file-name "ansible.cfg")))))

(add-to-list 'magic-mode-alist '(my-ansible-file-p . my-ansible-yaml-mode))
(setenv "ANSIBLE_NOCOLOR" "1")
(setenv "ANSIBLE_FORCE_COLOR" "0")

;; Avoid logging multi-megabyte completion replies on Emacs 29.
(add-hook 'my-ansible-yaml-mode-hook (lambda () (setq-local eglot-events-buffer-size 0)))

(defvar my-ansible-modules nil)
(defvar my-ansible-index-process nil)

(defun my-ansible-index-modules ()
  "Read installed module names once, without blocking editing."
  (when (and (not my-ansible-modules)
             (not (process-live-p my-ansible-index-process))
             (executable-find "ansible-doc"))
    (let ((default-directory (expand-file-name "~/")))
      (setq my-ansible-index-process
            (make-process
             :name "ansible-module-index" :noquery t
             :buffer (generate-new-buffer " *ansible-module-index*")
             :command '("ansible-doc" "-l" "-t" "module")
             :sentinel
             (lambda (proc _event)
               (when (memq (process-status proc) '(exit signal))
                 (with-current-buffer (process-buffer proc)
                   (when (zerop (process-exit-status proc))
                     (goto-char (point-min))
                     (while (re-search-forward "^ansible\\.[[:alnum:]_.]+"
                                               nil t)
                       (push (match-string-no-properties 0) my-ansible-modules)))
                   (kill-buffer (current-buffer))))))))))

(defun my-ansible-module-capf ()
  "Complete fully qualified Ansible keys locally. Leave values to Eglot."
  (when (and my-ansible-modules
             (looking-back "^[ \t]*\\(?:-[ \t]+\\)?\\(ans[[:alnum:]_.]*\\)"
                           (line-beginning-position))
             (not (looking-at-p "[[:alnum:]_.:]")))
    (list (match-beginning 1) (point) my-ansible-modules
          :exclusive 'no
          :exit-function (lambda (_candidate status)
                           (when (and (eq status 'finished) (eolp))
                             (insert ":"))))))

(defun my-ansible-completion-setup ()
  (when (and (eq major-mode 'my-ansible-yaml-mode) (not (file-remote-p default-directory)))
    (if (eglot-managed-p)
        (progn
          (my-ansible-index-modules)
          (add-hook 'completion-at-point-functions #'my-ansible-module-capf -50 t))
      (remove-hook 'completion-at-point-functions #'my-ansible-module-capf t))))

(add-hook 'eglot-managed-mode-hook #'my-ansible-completion-setup)

(defun my-ansible-refresh-modules ()
  "Rebuild the local completion list after installing collections."
  (interactive)
  (unless (process-live-p my-ansible-index-process)
    (setq my-ansible-modules nil)
    (my-ansible-index-modules)))

(provide 'programming-ansible)
;;; programming-ansible.el ends here
