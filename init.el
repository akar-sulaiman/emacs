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
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))

(require 'pdf-tools)
(pdf-tools-install)
(add-to-list 'auto-mode-alist '("\\.pdf\\'" . pdf-view-mode))

(require 'multiple-cursors)
    (global-set-key (kbd "C-S-c C-S-c")     'mc/edit-lines)
    (global-set-key (kbd "C->")             'mc/mark-next-like-this)
    (global-set-key (kbd "C-<")             'mc/mark-previous-like-this)
    (global-set-key (kbd "C-c C-<")         'mc/mark-all-like-this)
    (global-set-key (kbd "C-\"")            'mc/skip-to-next-like-this)

(require 'smex)
    (global-set-key (kbd "M-x")             'smex)
    (global-set-key (kbd "C-c C-c M-x")     'execute-extended-command)

(require 'duplicate-thing)
    (global-set-key (kbd "M-c")             'duplicate-thing)

(electric-pair-mode 1)
(add-hook 'org-mode-hook #'turn-on-org-cdlatex)


(require 'subr-x)

(defun rc/duplicate-line ()
  "Duplicate current line."
  (interactive)
  (let ((column (- (point) (point-at-bol)))
        (line (let ((s (thing-at-point 'line t)))
                (if s (string-remove-suffix "\n" s) ""))))
    (move-end-of-line 1)
    (newline)
    (insert line)
    (move-beginning-of-line 1)
    (forward-char column)))

(global-set-key (kbd "C-,") 'rc/duplicate-line)

(setq revert-without-query '("\\.pdf\\'" "\\.tex\\'"))
(add-hook 'doc-view-mode-hook #'auto-revert-mode)

(defun my/save-before-export (&rest _)
  (when (and (derived-mode-p 'org-mode) buffer-file-name)
    (save-buffer)))

(advice-add 'org-export-dispatch :before #'my/save-before-export)
(setq org-latex-caption-above nil)

(require 'yasnippet)
(yas-global-mode 1)
(yas-define-snippets
 'org-mode
 '(("beg" "\\begin{${1:equation}}\n$0\n\\end{$1}" "begin/end")))
