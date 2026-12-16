(require 'lib-go)
(require 'lib-py)
(require 'lib-eglot)
(require 'lib-company)
(require 'lib-snippets)

;; No config
(use-package flycheck)
(use-package magit)
(use-package lua-mode)
(use-package dockerfile-mode)

(use-package nginx-mode
  :mode
  ("\\.conf\\'" "\\.cfg\\'")
  :hook (nginx-mode . company-mode)  ;; Enable company-mode explicitly
)

(use-package yaml-mode
  :mode
  ("\\.yaml\\'" "\\.yml\\'")
  :hook (yaml-mode . (lambda ()
                       (company-mode 1)
                       (whitespace-mode 1))))

(setq yaml-indent-offset 2)

(add-hook 'yaml-mode-hook
          (lambda ()
            (setq-local indent-tabs-mode nil)
            (setq-local tab-width 2)))

(use-package ansible)
(add-hook 'yaml-mode-hook '(lambda () (ansible-mode 1)))
(use-package ansible-doc)
(add-hook 'yaml-mode-hook #'ansible-doc-mode)
(set-face-attribute 'ansible-task-label-face nil
                    :foreground nil     ;; inherit theme color
                    :weight 'normal)
;; Disable ANSI escape codes (^[) in ansbile doc buffer
(setenv "ANSIBLE_NOCOLOR" "1")
(setenv "ANSIBLE_FORCE_COLOR" "0")

(use-package terraform-mode
  :custom
  (terraform-indent-level 2)
  (terraform-format-on-save t)

  :config
  (defun my-terraform-mode-init ()
    (setq-local indent-tabs-mode nil)
    (setq-local tab-width 2))

  (add-hook 'terraform-mode-hook #'my-terraform-mode-init))

(use-package dtrt-indent
  :ensure t
  :commands (dtrt-indent-global-mode
             dtrt-indent-mode
             dtrt-indent-adapt
             dtrt-indent-undo
             dtrt-indent-diagnosis
             dtrt-indent-highlight)
  :config
  (dtrt-indent-global-mode))

(use-package indent-bars
  :hook ((yaml-mode . indent-bars-mode)
         (yaml-ts-mode . indent-bars-mode)
         (python-mode . indent-bars-mode)
         (python-ts-mode . indent-bars-mode))
  :custom
  (indent-bars-prefer-character t))

(provide 'lib-dev)
