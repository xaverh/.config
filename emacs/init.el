;;; -*- lexical-binding: t -*-

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("e8cba528aa84d32d40fec07197fb9c28088b1a2586b5d549e16a97ed820acecd"
     default))
 '(menu-bar-mode nil)
 '(scroll-bar-mode nil)
 '(size-indication-mode t)
 '(tool-bar-mode nil))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "Monaspace Neon Var" :foundry "UKWN" :width normal :height 143 :weight regular :slant normal :underline nil :overline nil :extend nil :strike-through nil :box nil :inverse-video nil :foreground "#e7e7e7" :background "#181818" :stipple nil :inherit nil))))
 '(cursor ((t (:background "#eeddbb"))))
 '(fixed-pitch ((t (:family "Monospace"))))
 '(variable-pitch ((((type w32)) (:foundry "outline" :family "Arial")) (t (:family "Sans Serif"))))
 '(escape-glyph ((t (:foreground "#b59487"))))
 '(homoglyph ((t (:foreground "#b59487"))))
 '(minibuffer-prompt ((t (:foreground "#b0b0b0" :inherit (bold)))))
 '(highlight ((t (:background "#432f2a"))))
 '(region ((t (:extend t :foreground "#b0b0b0" :background "#505050"))))
 '(shadow ((t (:foreground "#969696"))))
 '(secondary-selection ((t (:extend t :foreground "#969696" :background "#2f2f2f"))))
 '(trailing-whitespace ((t (:background "#5e1f20"))))
 '(font-lock-bracket-face ((t (:foreground "#e7e7e7"))))
 '(font-lock-builtin-face ((t (:foreground "#969696" :inherit (bold-italic)))))
 '(font-lock-comment-delimiter-face ((t (:foreground "#b59487" :inherit (italic)))))
 '(font-lock-comment-face ((t (:family "Monaspace Radon Var" :foundry "UKWN" :width normal :height 143 :weight regular :slant normal :foreground "#b59487" :inherit (italic)))))
 '(font-lock-constant-face ((t (:foreground "#e7e7e7"))))
 '(font-lock-delimiter-face ((t (:foreground "#e7e7e7"))))
 '(font-lock-doc-face ((t (:foreground "#969696" :inherit (italic)))))
 '(font-lock-doc-markup-face ((t (:foreground "#969696" :inherit (italic)))))
 '(font-lock-escape-face ((t (:inherit (font-lock-regexp-grouping-backslash)))))
 '(font-lock-function-call-face ((t (:foreground "#b0b0b0"))))
 '(font-lock-function-name-face ((t (:foreground "#b0b0b0"))))
 '(font-lock-keyword-face ((t (:foreground "#b0b0b0" :inherit (bold)))))
 '(font-lock-negation-char-face ((t (:foreground "#e7e7e7"))))
 '(font-lock-number-face ((t (:foreground "#e7e7e7"))))
 '(font-lock-misc-punctuation-face ((t (:foreground "#e7e7e7"))))
 '(font-lock-operator-face ((t (:foreground "#b0b0b0" :inherit (bold)))))
 '(font-lock-preprocessor-face ((t (:foreground "#969696" :inherit (bold-italic)))))
 '(font-lock-property-name-face ((t (:inherit (font-lock-variable-name-face)))))
 '(font-lock-property-use-face ((t (:inherit (font-lock-property-name-face)))))
 '(font-lock-punctuation-face ((t (:foreground "#e7e7e7"))))
 '(font-lock-regexp-grouping-backslash ((t (:foreground "#b0b0b0" :inherit (bold)))))
 '(font-lock-regexp-grouping-construct ((t (:foreground "#b0b0b0" :inherit (bold)))))
 '(font-lock-string-face ((t (:foreground "#969696"))))
 '(font-lock-type-face ((t (:foreground "#969696" :inherit (bold-italic)))))
 '(font-lock-variable-name-face ((t (:inherit (italic)))))
 '(font-lock-variable-use-face ((t (:inherit (italic)))))
 '(font-lock-warning-face ((t (:foreground "#c0b080" :inherit (bold)))))
 '(button ((t (:foreground "#b59487" :inherit (underline)))))
 '(link ((t (:foreground "#b59487" :inherit (underline)))))
 '(link-visited ((t (:foreground "#969696" :inherit (underline)))))
 '(fringe ((t (:foreground "#b59487"))))
 '(header-line ((t (:foreground "#969696" :background "#2f2f2f"))))
 '(tooltip ((t (:foreground "#b59487" :background "#432f2a"))))
 '(mode-line ((t (:box (:line-width (1 . 1) :color "#727272" :style nil) :foreground "#b0b0b0" :background "#505050"))))
 '(mode-line-buffer-id ((t (:foreground "#b0b0b0" :inherit (bold)))))
 '(mode-line-emphasis ((t (:foreground "#b0b0b0" :inherit (bold)))))
 '(mode-line-highlight ((t (:background "#432f2a"))))
 '(mode-line-inactive ((t (:box (:line-width (1 . 1) :color "#727272" :style nil) :foreground "#969696" :background "#2f2f2f"))))
 '(isearch ((t (:foreground "#e7e7e7" :background "#505050"))))
 '(isearch-fail ((t (:inherit (underline bold)))))
 '(lazy-highlight ((t (:foreground "#969696" :inherit (underline italic)))))
 '(match ((t (:foreground "#969696" :background "#2f2f2f"))))
 '(next-error ((t (:background "#432f2a"))))
 '(query-replace ((t (:inherit (isearch))))))



(defun my/meow-avy-select ()
  "Select from current cursor position to an Avy target."
  (interactive)
  (unless (region-active-p)
    (push-mark (point) t t))
  (call-interactively #'avy-goto-char-timer))

(defun my/meow-avy-select ()
  "Select from current cursor position to an Avy target."
  (interactive)
  (unless (region-active-p)
    (push-mark (point) t t))
  (call-interactively #'avy-goto-char-timer))

(use-package meow
  :ensure t
  :config
  (defun meow-setup ()
    (setq meow-cheatsheet-layout meow-cheatsheet-layout-qwerty)
    (meow-motion-overwrite-define-key
     '("j" . meow-next)
     '("k" . meow-prev)
     '("<escape>" . ignore))
    (meow-leader-define-key
     ;; SPC j/k will run the original command in MOTION state.
     '("j" . "H-j")
     '("k" . "H-k")
     ;; Use SPC (0-9) for digit arguments.
     '("1" . meow-digit-argument)
     '("2" . meow-digit-argument)
     '("3" . meow-digit-argument)
     '("4" . meow-digit-argument)
     '("5" . meow-digit-argument)
     '("6" . meow-digit-argument)
     '("7" . meow-digit-argument)
     '("8" . meow-digit-argument)
     '("9" . meow-digit-argument)
     '("0" . meow-digit-argument)
     '("/" . meow-keypad-describe-key)
     '("?" . meow-cheatsheet))
    (meow-normal-define-key
     '("0" . meow-expand-0)
     '("9" . meow-expand-9)
     '("8" . meow-expand-8)
     '("7" . meow-expand-7)
     '("6" . meow-expand-6)
     '("5" . meow-expand-5)
     '("4" . meow-expand-4)
     '("3" . meow-expand-3)
     '("2" . meow-expand-2)
     '("1" . meow-expand-1)
     '("-" . negative-argument)
     '(";" . meow-reverse)
     '("," . meow-inner-of-thing)
     '("." . meow-bounds-of-thing)
     '("[" . meow-beginning-of-thing)
     '("]" . meow-end-of-thing)
     '("a" . meow-append)
     '("A" . meow-open-below)
     '("b" . meow-back-word)
     '("B" . meow-back-symbol)
     '("c" . meow-change)
     '("d" . meow-delete)
     '("D" . meow-backward-delete)
     '("e" . meow-next-word)
     '("E" . meow-next-symbol)
     '("f" . avy-goto-char-timer)
     '("F" . meow-find)
     '("g" . meow-cancel-selection)
     '("G" . meow-grab)
     '("h" . meow-left)
     '("H" . meow-left-expand)
     '("i" . meow-insert)
     '("I" . meow-open-above)
     '("j" . meow-next)
     '("J" . meow-next-expand)
     '("k" . meow-prev)
     '("K" . meow-prev-expand)
     '("l" . meow-right)
     '("L" . meow-right-expand)
     '("m" . meow-join)
     '("M" . eval-region)
     '("n" . meow-search)
     '("o" . meow-block)
     '("O" . meow-to-block)
     '("p" . meow-yank)
     '("q" . meow-quit)
     '("Q" . meow--line)
     '("r" . meow-replace)
     '("R" . meow-swap-grab)
     '("s" . meow-kill)
     '("t" . meow-till)
     '("u" . meow-undo)
     '("U" . meow-undo-in-selection)
     '("v" . meow-visit)
     '("V" . my/meow-avy-select)
     '("w" . meow-mark-word)
     '("W" . meow-mark-symbol)
     '("x" . meow-line)
     '("X" . meow-goto-line)
     '("y" . meow-save)
     '("Y" . meow-sync-grab)
     '("z" . meow-pop-selection)
     '("'" . repeat)
     '("<escape>" . ignore)))
  (meow-setup)
  (meow-global-mode 1))

(use-package avy
  :ensure t
  :config
  (setq avy-timeout-seconds 0.3)

  ;; Custom action: jump to target and select the word/symbol with Meow
  (defun avy-action-meow-mark-word (pt)
    (goto-char pt)
    (meow-mark-word 1))

  (defun avy-action-meow-line (pt)
    (goto-char pt)
    (meow-line 1))

  ;; Trigger by typing the action key before selecting the Avy hint
  (setf (alist-get ?w avy-dispatch-alist) 'avy-action-meow-mark-word
        (alist-get ?x avy-dispatch-alist) 'avy-action-meow-line))

