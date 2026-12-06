;;; -*- lexical-binding: t -*-

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(menu-bar-mode nil)
 '(scroll-bar-mode nil)
 '(size-indication-mode t)
 '(tool-bar-mode nil))

;;   '((almond
;;      (fg             . "#40282e")
;;      (bg             . "#fef8ed")
;;      (cursor         . "#902728")
;;      (comment        . "#880058")
;;      (prompt         . "#206038")
;;      (shadow         . "#6a6098")
;;      (highlight      . "#fee1ce")
;;      (region-bg      . "#cce7b4")
;;      (secondary-bg   . "#efe4e6")
;;      (trailing       . "#f4bbc7")
;;      (warning        . "#704000")
;;      (mode-line-box  . "#c9a3b4"))
;;     (marble
;;      (fg             . "#202020")
;;      (bg             . "#ededed")
;;      (cursor         . "#403030")
;;      (comment        . "#603d3a")
;;      (prompt         . "#404040")
;;      (shadow         . "#595959")
;;      (highlight      . "#e5d7c5")
;;      (region-bg      . "#b0b0b0")
;;      (secondary-bg   . "#dfdfdf")
;;      (trailing       . "#e3bebc")
;;      (warning        . "#60400f")
;;      (mode-line-box  . "#9a9a9a"))
;;     (obsidian
;;      (fg             . "#e7e7e7")
;;      (bg             . "#181818")
;;      (cursor         . "#eeddbb")
;;      (comment        . "#b59487")
;;      (prompt         . "#b0b0b0")
;;      (shadow         . "#969696")
;;      (highlight      . "#432f2a")
;;      (region-bg      . "#505050")
;;      (secondary-bg   . "#2f2f2f")
;;      (trailing       . "#5e1f20")
;;      (warning        . "#c0b080")
;;      (mode-line-box  . "#727272"))
;;     (mies
;;      ;; Dark monochrome Bauhaus palette inspired by Mies.vim
;;      ;; (https://github.com/jaredgorski/Mies.vim)
;;      (fg             . "#D0D0D0")
;;      (bg             . "#121212")
;;      (cursor         . "#D0D0D0")
;;      (comment        . "#767676")
;;      (prompt         . "#D0D0D0")
;;      (shadow         . "#949494")
;;      (highlight      . "#262626")
;;      (region-bg      . "#49483E")
;;      (secondary-bg   . "#1c1c1c")
;;      (trailing       . "#D70000")
;;      (warning        . "#D7AF00")
;;      (mode-line-box  . "#767676")))

(let ((fg            "#D0D0D0")
      (bg            "#121212")
      (cursor        "#D0D0D0")
      (comment       "#767676")
      (prompt        "#D0D0D0")
      (shadow        "#949494")
      (highlight     "#262626")
      (region-bg     "#49483E")
      (secondary-bg  "#1c1c1c")
      (trailing      "#D70000")
      (warning       "#D7AF00")
      (mode-line-box "#767676"))

  (custom-set-faces
   ;; Base
   `(default ((t (:family "Monaspace Neon Var"
                  :foundry "UKWN"
                  :height 143
                  :foreground ,fg
                  :background ,bg
                  :inherit nil))))

   `(cursor ((t (:background ,cursor))))
   `(fixed-pitch ((t (:family "Monospace"))))
   `(variable-pitch ((((type w32)) (:foundry "outline" :family "Arial"))
                     (t (:family "Sans Serif"))))

   ;; Simple
   `(escape-glyph ((t (:foreground ,comment))))
   `(homoglyph ((t (:foreground ,comment))))
   `(minibuffer-prompt ((t (:foreground ,prompt :inherit bold))))
   `(highlight ((t (:background ,highlight))))
   `(region ((t (:extend t
                 :foreground ,prompt
                 :background ,region-bg
                 :weight bold))))
   `(shadow ((t (:foreground ,shadow))))
   `(secondary-selection ((t (:extend t
                              :foreground ,shadow
                              :background ,secondary-bg))))
   `(trailing-whitespace ((t (:background ,trailing))))

   ;; Structural feedback
   `(show-paren-match ((t (:foreground "green" :weight bold))))
   `(show-paren-mismatch ((t (:foreground "red" :weight bold))))

   ;; Font-lock
   `(font-lock-builtin-face ((t (:foreground ,shadow :inherit bold-italic))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,comment :inherit italic))))
   `(font-lock-comment-face ((t (:family "Monaspace Radon Var"
                                 :foundry "UKWN"
                                 :height 143
                                 :weight regular
                                 :slant italic
                                 :foreground ,comment))))
   `(font-lock-doc-face ((t (:foreground ,shadow :inherit italic))))
   `(font-lock-doc-markup-face ((t (:foreground ,shadow :inherit italic))))
   `(font-lock-function-call-face ((t (:foreground ,prompt))))
   `(font-lock-function-name-face ((t (:foreground ,prompt))))
   `(font-lock-keyword-face ((t (:foreground ,prompt :inherit bold))))
   `(font-lock-operator-face ((t (:foreground ,prompt :inherit bold))))
   `(font-lock-preprocessor-face ((t (:foreground ,shadow :inherit bold-italic))))
   `(font-lock-regexp-grouping-backslash ((t (:foreground ,prompt :inherit bold))))
   `(font-lock-regexp-grouping-construct ((t (:foreground ,prompt :inherit bold))))
   `(font-lock-string-face ((t (:foreground ,shadow))))
   `(font-lock-type-face ((t (:foreground ,shadow :inherit bold-italic))))
   `(font-lock-variable-name-face ((t (:inherit italic))))
   `(font-lock-variable-use-face ((t (:inherit italic))))
   `(font-lock-warning-face ((t (:foreground ,warning :inherit bold))))

   ;; UI
   `(button ((t (:foreground ,comment :inherit underline))))
   `(link ((t (:foreground ,comment :inherit underline))))
   `(link-visited ((t (:foreground ,shadow :inherit underline))))
   `(fringe ((t (:foreground ,comment))))
   `(header-line ((t (:foreground ,shadow :background ,secondary-bg))))
   `(tooltip ((t (:foreground ,comment :background ,highlight))))

   `(mode-line ((t (:box (:line-width (1 . 1) :color ,mode-line-box :style nil)
                  :foreground ,prompt
                  :background ,region-bg
                  :inverse-video nil))))
   `(mode-line-buffer-id ((t (:foreground "#FFFFFF" :weight bold))))
   `(mode-line-emphasis ((t (:foreground ,prompt :inherit bold))))
   `(mode-line-highlight ((t (:background ,highlight))))
   `(mode-line-inactive ((t (:box (:line-width (1 . 1) :color ,mode-line-box :style nil)
                           :foreground ,shadow
                           :background ,secondary-bg
                           :inverse-video nil))))

   `(isearch ((t (:foreground ,fg :background ,region-bg))))
   `(isearch-fail ((t (:inherit (underline bold)))))
   `(lazy-highlight ((t (:foreground ,shadow :inherit (underline italic)))))
   `(match ((t (:foreground ,shadow :background ,secondary-bg))))
   `(next-error ((t (:background ,highlight))))
   `(query-replace ((t (:inherit isearch))))

   ;; Tab bar
   `(tab-bar-tab ((t (:background ,region-bg
                      :foreground ,prompt
                      :inherit bold
                      :box (:line-width (1 . 1) :style released-button)))))
   `(tab-bar-tab-inactive ((t (:background ,bg
                               :foreground ,shadow
                               :inherit tab-bar-tab))))

   ;; Optional defensive resets
   '(Info-quoted ((t nil)))
   '(completions-first-difference ((t nil)))
   '(markdown-code-face ((t nil)))))

(use-package avy
  :ensure nil
  :config
  (setq avy-timeout-seconds 0.3))

(setopt cua-mode t)

(require 'which-key)
(which-key-mode)

(require 'package)

;; Enable MELPA (GNU ELPA + NonGNU ELPA are already on by default)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; Optional: auto-install any missing package
(setq use-package-always-ensure nil)

;; avy (from GNU ELPA)
(use-package avy
  :bind ("C-:" . avy-goto-char))

(defun meow-setup ()
  (setq meow-cheatsheet-layout meow-cheatsheet-layout-qwerty)
  (meow-motion-overwrite-define-key
   '("j" . meow-next)
   '("k" . meow-prev)
   '("<escape>" . ignore))
  (meow-leader-define-key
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
   '("f" . meow-find)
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
   '("n" . meow-search)
   '("o" . meow-block)
   '("O" . meow-to-block)
   '("p" . meow-yank)
   '("q" . meow-quit)
   '("Q" . meow-goto-line)
   '("r" . meow-replace)
   '("R" . meow-swap-grab)
   '("s" . meow-kill)
   '("t" . meow-till)
   '("u" . meow-undo)
   '("U" . meow-undo-in-selection)
   '("v" . meow-visit)
   '("w" . meow-mark-word)
   '("W" . meow-mark-symbol)
   '("x" . meow-line)
   '("X" . meow-goto-line)
   '("y" . meow-save)
   '("Y" . meow-sync-grab)
   '("z" . meow-pop-selection)
   '("'" . repeat)
   '("<escape>" . ignore)))

(require 'meow)
(meow-setup)
(meow-global-mode 1)
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "Monaspace Neon Var" :foundry "UKWN" :height 143 :foreground "#D0D0D0" :background "#121212" :inherit nil))))
 '(Info-quoted ((t nil)))
 '(button ((t (:foreground "#767676" :inherit underline))))
 '(completions-first-difference ((t nil)))
 '(cursor ((t (:background "#D0D0D0"))))
 '(escape-glyph ((t (:foreground "#767676"))))
 '(fixed-pitch ((t (:family "Monospace"))))
 '(font-lock-builtin-face ((t (:foreground "#949494" :inherit bold-italic))))
 '(font-lock-comment-delimiter-face ((t (:foreground "#767676" :inherit italic))))
 '(font-lock-comment-face ((t (:foreground "gray46" :slant italic :weight regular :height 143 :foundry "UKWN" :family "Monaspace Radon Var"))))
 '(font-lock-doc-face ((t (:foreground "#949494" :inherit italic))))
 '(font-lock-doc-markup-face ((t (:foreground "#949494" :inherit italic))))
 '(font-lock-function-call-face ((t (:foreground "#D0D0D0"))))
 '(font-lock-function-name-face ((t (:foreground "#D0D0D0"))))
 '(font-lock-keyword-face ((t (:foreground "#D0D0D0" :inherit bold))))
 '(font-lock-operator-face ((t (:foreground "#D0D0D0" :inherit bold))))
 '(font-lock-preprocessor-face ((t (:foreground "#949494" :inherit bold-italic))))
 '(font-lock-regexp-grouping-backslash ((t (:foreground "#D0D0D0" :inherit bold))))
 '(font-lock-regexp-grouping-construct ((t (:foreground "#D0D0D0" :inherit bold))))
 '(font-lock-string-face ((t (:foreground "#949494"))))
 '(font-lock-type-face ((t (:foreground "#949494" :inherit bold-italic))))
 '(font-lock-variable-name-face ((t (:inherit italic))))
 '(font-lock-variable-use-face ((t (:inherit italic))))
 '(font-lock-warning-face ((t (:foreground "#D7AF00" :inherit bold))))
 '(fringe ((t (:foreground "#767676"))))
 '(header-line ((t (:foreground "#949494" :background "#1c1c1c"))))
 '(highlight ((t (:background "#262626"))))
 '(homoglyph ((t (:foreground "#767676"))))
 '(isearch ((t (:foreground "#D0D0D0" :background "#49483E"))))
 '(isearch-fail ((t (:inherit (underline bold)))))
 '(lazy-highlight ((t (:foreground "#949494" :inherit (underline italic)))))
 '(link ((t (:foreground "#767676" :inherit underline))))
 '(link-visited ((t (:foreground "#949494" :inherit underline))))
 '(markdown-code-face ((t nil)))
 '(match ((t (:foreground "#949494" :background "#1c1c1c"))))
 '(minibuffer-prompt ((t (:foreground "#D0D0D0" :inherit bold))))
 '(mode-line ((t (:box (:line-width (1 . 1) :color "#767676" :style nil) :foreground "#D0D0D0" :background "#49483E" :inverse-video nil))))
 '(mode-line-buffer-id ((t (:foreground "#FFFFFF" :weight bold))))
 '(mode-line-emphasis ((t (:foreground "#D0D0D0" :inherit bold))))
 '(mode-line-highlight ((t (:background "#262626"))))
 '(mode-line-inactive ((t (:box (:line-width (1 . 1) :color "#767676" :style nil) :foreground "#949494" :background "#1c1c1c" :inverse-video nil))))
 '(next-error ((t (:background "#262626"))))
 '(query-replace ((t (:inherit isearch))))
 '(region ((t (:extend t :foreground "#D0D0D0" :background "#49483E" :weight bold))))
 '(secondary-selection ((t (:extend t :foreground "#949494" :background "#1c1c1c"))))
 '(shadow ((t (:foreground "#949494"))))
 '(show-paren-match ((t (:foreground "green" :weight bold))))
 '(show-paren-mismatch ((t (:foreground "red" :weight bold))))
 '(tab-bar-tab ((t (:background "#49483E" :foreground "#D0D0D0" :inherit bold :box (:line-width (1 . 1) :style released-button)))))
 '(tab-bar-tab-inactive ((t (:background "#121212" :foreground "#949494" :inherit tab-bar-tab))))
 '(tooltip ((t (:foreground "#767676" :background "#262626"))))
 '(trailing-whitespace ((t (:background "#D70000"))))
 '(variable-pitch ((((type w32)) (:foundry "outline" :family "Arial")) (t (:family "Sans Serif")))))
