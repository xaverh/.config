;;; -*- lexical-binding: t; -*-

(setq viper-inhibit-startup-message 't)
(setq viper-expert-level '5)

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

(setq viper-mode t)
(require 'viper)

(defun viper-go-to-nth-or-first-line (arg)
  "Go to first line (or ARG-th line). When used as a motion (d/y/c/…), behaves exactly like 1G / nG."
  (interactive "P")
  (let ((val (viper-P-val arg))
        (com (viper-getcom arg)))
    (if com
        ;; Operator pending → reuse the native line motion
        (viper-goto-line (or val 1))
      ;; Plain motion
      (viper-goto-line (or val 1)))))

;; Helper that consumes the second "g"
(defun viper-g-prefix (arg)
  "Handle g and gg (including as motions)."
  (interactive "P")
  (let ((next (read-char)))
    (cond
     ((eq next ?g)
      (viper-go-to-nth-or-first-line arg))
     (t
      ;; optional: fall back to native G behaviour or ignore
      (viper-goto-line arg)))))

(define-key viper-vi-global-user-map (kbd "g") #'viper-g-prefix)
;; you can still bind "gg" for non-operator use if you want,
;; but the function above already covers it
;; Add a key (here 'N') so Viper recognises it as a motion
(add-to-list 'viper-movement-commands ?N)

(defun viper-avy-goto-char (arg)
  "Move to a character chosen with Avy. Works as a Viper motion
with operators such as d, y, c."
  (interactive "P")
  (let ((val (viper-p-val arg))
        (com (viper-getcom arg)))
    (when com
      (viper-move-marker-locally 'viper-com-point (point)))
    ;; Must be called interactively so it prompts for the char
    (call-interactively #'avy-goto-char)
    (when com
      (viper-execute-com 'viper-avy-goto-char val com))))

;; Bind it in Vi state
(define-key viper-vi-global-user-map (kbd "N") #'viper-avy-goto-char)

;; Boon with the Vim-like hjkl movement layout
;(use-package boon
;  :ensure t
;  :demand t
;  :config
;  (require 'boon-qwerty-hjkl)   ; hjkl movement variant
;  (boon-mode))                  ; enable globally

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(cursor ((t (:background "dark salmon")))))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(viper-emacs-state-cursor-color "goldenrod"))

(setq viper-insert-state-cursor-color "DeepSkyBlue")
(setq viper-replace-overlay-cursor-color "OrangeRed")
(setq viper-vi-state-cursor-color "DarkSalmon")
