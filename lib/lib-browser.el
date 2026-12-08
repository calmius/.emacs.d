;; Built-in browser: EWW
(use-package eww
  :ensure nil
  :commands (eww eww-browse-url)
  :bind (("C-c w" . eww))
  :custom
  ;; Open URLs inside Emacs
  (browse-url-browser-function 'eww-browse-url)

  ;; Search engine
  (eww-search-prefix "https://www.google.com/search?q=")

  ;; Browser rendering
  (shr-use-fonts nil)
  (shr-use-colors nil)
  (shr-width 100))

(provide 'lib-browser)
