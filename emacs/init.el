;;; -*- lexical-binding: t; -*-

;(setq viper-inhibit-startup-message 't)
;(setq viper-expert-level '5)

(setopt cua-mode t)

(set-face-attribute 'default nil
                    :family "PP Right Serif Mono"
                    :height 160
                    :weight 'regular
                    :slant 'normal
                    :width 'normal)

(require 'package)
;; Enable MELPA (GNU ELPA + NonGNU ELPA are already on by default)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; Optional: auto-install any missing package
(setq use-package-always-ensure t)

;; avy (from GNU ELPA)
(use-package avy
  :bind ("C-:" . avy-goto-char))

;(setq viper-mode t)
;(require 'viper)

;(defun viper-go-to-nth-or-first-line (arg)
;  "Go to the first line of the document, or the ARG-nth."
;  (interactive "P")
;  (if arg
;      (viper-goto-line arg)
;    (viper-goto-line 1)))
;
;(define-key viper-vi-global-user-map (kbd "gg") 'viper-go-to-nth-or-first-line)

;; Boon with the Vim-like hjkl movement layout
(use-package boon
  :ensure t
  :demand t
  :config
  (require 'boon-qwerty-hjkl)   ; hjkl movement variant
  (boon-mode))                  ; enable globally

