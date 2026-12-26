;; -*- lexical-binding: t; -*-
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file)


(ido-mode 1)
(ido-everywhere 1)
(add-to-list 'default-frame-alist '(font. "Iosevka-20"))
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(setq display-line-numbers-type 'relative)
(add-hook 'pdf-view-mode-hook (lambda() ('global-display-line-numbers-mode 0)))
(global-display-line-numbers-mode 1)


(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

(with-eval-after-load 'doom-themes
  (set-face-attribute 'font-lock-keyword-face nil
                      :foreground "#E5B567"))

(require 'pdf-tools)
(pdf-tools-install)
(add-to-list 'auto-mode-alist '("\\.pdf\\'" . pdf-view-mode))
