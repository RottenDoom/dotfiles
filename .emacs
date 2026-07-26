;; ~/.emacs
;; my config file
(setq custom-file "~/.emacs.custom.el")

(add-to-list 'default-frame-alist `(font . "Consolas-13"))

;; removes the startup screen
(setq inhibit-startup-screen t)
(setq initial-scratch-message nil)
(setq initial-scratch-message "")

;; makes the initial buffer as notes file
(setq initial-buffer-choice
      (lambda ()
        (get-buffer-create "*todo*")))

(setq default-directory "~/")
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(global-display-line-numbers-mode 1)
(setq-default fill-column 275)

;; defaults
(setq c-default-style "bsd")
(setq c-basic-offset 8)
(setq-default indent-tab-mode t)
(setq-default buffer-file-coding-system 'utf-8-unix)
(setq tab-width 8)
(setq-default tab-width 8)

(setq compilation-ask-about-save nil)
(setq compilation-save-all-source-buffers nil)

(setq compilation-scroll-output t)

(defun move-line-up ()
  (interactive)
  (transpose-lines 1)
  (forward-line -2))

(defun move-line-down ()
  (interactive)
  (forward-line 1)
  (transpose-lines 1)
  (forward-line -1))

(global-set-key (kbd "<f5>") #'cp/compile-and-run)
(global-set-key (kbd "<f6>") #'cp/compile-and-test)
(global-set-key (kbd "M-<up>") 'move-line-up)
(global-set-key (kbd "M-<down>") 'move-line-down)

(electric-pair-mode 1)
(electric-indent-mode 1)

(setq-default tab-always-indent t)

(add-hook 'c-mode-common-hook
          (lambda ()
            (c-toggle-electric-state 1)))

(setq split-height-threshold nil)
(setq split-width-threshold nil)

(defun two-pane-layout ()
  (when (= (count-windows) 1)
    (split-window-right)))

(add-hook 'find-file-hook #'two-pane-layout)
(setq pop-up-windows nil) ;; makes the file cycle instead of splitting further


(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/"))
(package-initialize)

(unless (package-installed-p 'which-key)
  (package-refresh-contents)
  (package-install 'which-key))
(which-key-mode)

(unless (package-installed-p 'ivy)
  (package-install 'ivy))

(ivy-mode 1) ;; fuzzy incremental search type shit

(unless (package-installed-p 'projectile)
  (package-install 'projectile))

(projectile-mode +1)
(define-key projectile-mode-map (kbd "C-c p") 'projectile-command-map)

;; Probably do not need git in emacs
;; (unless (package-installed-p 'magit)
  ;; (package-install 'magit))
;; (global-set-key (kbd "C-x g") 'magit-status)

;; backing up clutters git
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq create-lockfiles nil)

(load-file custom-file)