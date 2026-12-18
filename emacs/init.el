;;; -*- lexical-binding: t -*-

;; Packages are provided by Guix (system profile).
;; On non-Guix systems (e.g. Windows) install avy, meow and meow-tree-sitter
;; via package.el / MELPA or manually. which-key is built-in.

(require 'which-key)
(which-key-mode)

(require 'avy)
(global-set-key (kbd "C-:") 'avy-goto-char)
(setq avy-timeout-seconds 0.3)

(require 'meow)
(setq meow-cheatsheet-layout meow-cheatsheet-layout-qwerty)

(meow-motion-overwrite-define-key
 '("j" . meow-next)
 '("k" . meow-prev)
 '("<escape>" . ignore))

(meow-leader-define-key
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
 '("'" . meow-bounds-of-thing)
 '("[" . meow-beginning-of-thing)
 '("]" . meow-end-of-thing)
 '("a" . meow-append)
 '("A" . meow-open-below)
 '("b" . meow-back-word)
 '("B" . meow-back-symbol)
 '("c" . meow-change)
 '("d" . meow-kill)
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
 '("t" . meow-till)
 '("u" . meow-undo)
 '("U" . meow-undo-in-selection)
 '("v" . meow-visit)
 '("V" . meow-line)
 '("w" . meow-mark-word)
 '("W" . meow-mark-symbol)
 '("x" . meow-delete)
 '("X" . meow-goto-line)
 '("y" . meow-save)
 '("Y" . meow-sync-grab)
 '("z" . meow-pop-selection)
 '("." . repeat)
 '("<" . beginning-of-buffer)
 '(">" . end-of-buffer)
 '("<escape>" . ignore))
(meow-global-mode 1)

(require 'meow-tree-sitter)
(meow-tree-sitter-register-defaults)

;; Fossil VC backend (emacs-vc-fossil).
;; Register it and autoload so VC loads the backend only when needed.
(add-to-list 'vc-handled-backends 'Fossil t)
(autoload 'vc-fossil-registered "vc-fossil")

;; Prettier (formats on save). Only enable for languages it supports
;; and only when a prettier binary can be found (local node_modules
;; or on PATH). See https://prettier.io/docs/en/index.html.
(require 'prettier-js)
(setq prettier-js-use-modules-bin t)

(defun my/prettier-js-maybe-enable ()
  "Enable `prettier-js-mode' only if a prettier executable is available."
  (when (or (prettier-js--find-node-modules-bin)
            (executable-find prettier-js-command))
    (prettier-js-mode 1)))

(dolist (mode '(js-mode js2-mode rjsx-mode
                typescript-mode typescript-ts-mode tsx-ts-mode
                json-mode json-ts-mode
                css-mode scss-mode less-css-mode
                html-mode mhtml-mode web-mode vue-mode
                markdown-mode gfm-mode
                yaml-mode
                graphql-mode
                mdx-mode))
  (add-hook (intern (format "%s-hook" mode)) #'my/prettier-js-maybe-enable))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:inherit nil :extend nil :stipple nil :inverse-video nil :box nil :strike-through nil :overline nil :underline nil :slant normal :weight regular :height 143 :width normal :family "IBM Plex Mono Var"))))
 '(company-scrollbar-bg ((((type tty) (min-colors 256) (background dark)) (:background "color-241")) (((background dark)) (:background "#666666")) (((background light)) (:background "#dddddd"))))
 '(company-scrollbar-fg ((((type tty) (min-colors 256) (background dark)) (:background "color-248")) (((background dark)) (:background "#aaaaaa")) (((background light)) (:background "#888888"))))
 '(company-tooltip ((((type tty) (min-colors 256) (background dark)) (:background "color-235" :foreground "color-15")) (((background dark)) (:background "#222222" :foreground "#ffffff")) (((background light)) (:background "#efefef" :foreground "#000000"))))
 '(company-tooltip-annotation ((((type tty) (min-colors 256) (background dark)) (:background "color-235" :foreground "color-248" :italic t)) (((background dark)) (:background "#222222" :foreground "#aaaaaa" :italic t)) (((background light)) (:background "#efefef" :foreground "#888888" :italic t))))
 '(company-tooltip-annotation-selection ((((type tty) (min-colors 256) (background dark)) (:background "color-241" :foreground "color-15" :italic t)) (((background dark)) (:background "#666666" :foreground "#ffffff" :italic t)) (((background light)) (:background "#dddddd" :foreground "#000000" :italic t))))
 '(company-tooltip-common ((t (:bold t))))
 '(company-tooltip-common-selection ((t (:bold t))))
 '(company-tooltip-selection ((((type tty) (min-colors 256) (background dark)) (:background "color-241" :foreground "color-15")) (((background dark)) (:background "#666666" :foreground "#ffffff")) (((background light)) (:background "#dddddd" :foreground "#000000"))))
 '(completions-common-part ((t (:bold t :underline t))))
 '(diff-hl-change ((((type tty) (min-colors 256) (background dark)) (:background "color-214" :foreground "color-214")) (t (:background "#fda50f" :foreground "#fda50f"))))
 '(diff-hl-delete ((((type tty) (min-colors 256) (background dark)) (:background "color-9" :foreground "color-9")) (t (:background "#ff0000" :foreground "#ff0000"))))
 '(diff-hl-insert ((((type tty) (min-colors 256) (background dark)) (:background "color-10" :foreground "color-10")) (t (:background "#00ff00" :foreground "#00ff00"))))
 '(eshell-ls-archive ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-backup ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-clutter ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-directory ((((type tty) (min-colors 256) (background dark)) (:foreground "color-15" :bold t)) (((background dark)) (:foreground "#ffffff" :bold t)) (((background light)) (:foreground "#000000" :bold t))))
 '(eshell-ls-executable ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-missing ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-product ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-readonly ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-special ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-symlink ((t (:inherit eshell-ls-unreadable))))
 '(eshell-prompt ((((type tty) (min-colors 256) (background dark)) (:foreground "color-15" :bold t)) (((background dark)) (:foreground "#ffffff" :bold t)) (((background light)) (:foreground "#000000" :bold t))))
 '(font-lock-builtin-face ((t (:weight bold))))
 '(font-lock-comment-face ((((type tty) (min-colors 256) (background dark)) (:foreground "color-248" :italic t)) (((background dark)) (:foreground "#aaaaaa" :italic t)) (((background light)) (:foreground "#888888" :italic t))))
 '(font-lock-constant-face ((t (:bold t :italic t))))
 '(font-lock-doc-face ((t (:inherit font-lock-comment-face))))
 '(font-lock-function-name-face ((t (:bold t))))
 '(font-lock-keyword-face ((t (:bold t))))
 '(font-lock-preprocessor-face ((t (:italic t))))
 '(font-lock-string-face ((((type tty) (min-colors 256) (background dark)) (:foreground "color-224")) (((background dark)) (:foreground "#a7bca4")) (((background light)) (:foreground "#3c5e2b"))))
 '(font-lock-type-face ((t (:italic t))))
 '(font-lock-variable-name-face ((t (:slant italic))))
 '(font-lock-warning-face ((((type tty) (min-colors 256) (background dark)) (:foreground "color-15" :underline (:color "color-9" :style wave))) (((background dark)) (:foreground "#ffffff" :underline (:color "#ff0000" :style wave))) (((background light)) (:foreground "#000000" :underline (:color "#ff0000" :style wave)))))
 '(fringe ((((type tty) (min-colors 256) (background dark)) (:background "color-0")) (((background dark)) (:background "#000000")) (((background light)) (:background "#ffffff"))))
 '(git-gutter:added ((((type tty) (min-colors 256) (background dark)) (:background "color-10" :foreground "color-10")) (t (:background "#00ff00" :foreground "#00ff00"))))
 '(git-gutter:deleted ((((type tty) (min-colors 256) (background dark)) (:background "color-9" :foreground "color-9")) (t (:background "#ff0000" :foreground "#ff0000"))))
 '(git-gutter:modified ((((type tty) (min-colors 256) (background dark)) (:background "color-214" :foreground "color-214")) (t (:background "#fda50f" :foreground "#fda50f"))))
 '(highlight-current-line-face ((t (:inherit hl-line))))
 '(hl-line ((((type tty) (min-colors 256) (background dark)) (:background "color-235")) (((background dark)) (:background "#222222")) (((background light)) (:background "#efefef"))))
 '(ido-first-match ((t (:bold t))))
 '(ido-only-match ((t (:bold t))))
 '(ido-subdir ((t (:italic t))))
 '(ido-vertical-match-face ((t (:bold t :italic nil))))
 '(ido-virtual ((((type tty) (min-colors 256) (background dark)) (:foreground "color-248")) (((background dark)) (:foreground "#aaaaaa")) (((background light)) (:foreground "#888888"))))
 '(isearch ((((type tty) (min-colors 256) (background dark)) (:background "color-248" :foreground "color-15" :bold t)) (((background dark)) (:background "#aaaaaa" :foreground "#ffffff" :bold t)) (((background light)) (:background "#888888" :foreground "#000000" :bold t))))
 '(lazy-highlight ((((type tty) (min-colors 256) (background dark)) (:background "color-241" :foreground "color-15")) (((background dark)) (:background "#666666" :foreground "#ffffff")) (((background light)) (:background "#dddddd" :foreground "#000000"))))
 '(line-number ((((type tty) (min-colors 256) (background dark)) (:foreground "color-241")) (((background dark)) (:foreground "#666666")) (((background light)) (:foreground "#dddddd"))))
 '(link ((t (:underline t))))
 '(linum ((t (:inherit line-number))))
 '(minibuffer-prompt ((((type tty) (min-colors 256) (background dark)) (:weight bold :foreground "color-15")) (((background dark)) (:weight bold :foreground "#ffffff")) (((background light)) (:weight bold :foreground "#000000"))))
 '(mode-line ((((type tty) (min-colors 256) (background dark)) (:box (:line-width -1 :color "color-241") :background "color-235" :foreground "color-15")) (((background dark)) (:box (:line-width -1 :color "#666666") :background "#222222" :foreground "#ffffff")) (((background light)) (:box (:line-width -1 :color "#dddddd") :background "#efefef" :foreground "#000000"))))
 '(mode-line-inactive ((((type tty) (min-colors 256) (background dark)) (:box (:line-width -1 :color "color-241") :background "color-0" :foreground "color-241")) (((background dark)) (:box (:line-width -1 :color "#666666") :background "#000000" :foreground "#666666")) (((background light)) (:box (:line-width -1 :color "#dddddd") :background "#ffffff" :foreground "#dddddd"))))
 '(orderless-match-face-0 ((t (:bold t :underline t))))
 '(orderless-match-face-1 ((t (:bold t :underline t))))
 '(orderless-match-face-2 ((t (:bold t :underline t))))
 '(orderless-match-face-3 ((t (:bold t :underline t))))
 '(org-document-title ((((type tty) (min-colors 256) (background dark)) (:foreground "color-15")) (((background dark)) (:foreground "#ffffff")) (((background light)) (:foreground "#000000"))))
 '(org-done ((((type tty) (min-colors 256) (background dark)) (:bold t :foreground "color-10")) (t (:bold t :foreground "#00ff00"))))
 '(org-drawer ((((type tty) (min-colors 256) (background dark)) (:foreground "color-248")) (((background dark)) (:foreground "#aaaaaa")) (((background light)) (:foreground "#888888"))))
 '(org-headline-done ((((type tty) (min-colors 256) (background dark)) (:bold t :foreground "color-15")) (((background dark)) (:bold t :foreground "#ffffff")) (((background light)) (:bold t :foreground "#000000"))))
 '(org-property-value ((((type tty) (min-colors 256) (background dark)) (:italic t :foreground "color-248")) (((background dark)) (:italic t :foreground "#aaaaaa")) (((background light)) (:italic t :foreground "#888888"))))
 '(org-special-keyword ((((type tty) (min-colors 256) (background dark)) (:bold t :foreground "color-248")) (((background dark)) (:bold t :foreground "#aaaaaa")) (((background light)) (:bold t :foreground "#888888"))))
 '(org-table ((((type tty) (min-colors 256) (background dark)) (:foreground "color-248")) (((background dark)) (:foreground "#aaaaaa")) (((background light)) (:foreground "#888888"))))
 '(org-todo ((((type tty) (min-colors 256) (background dark)) (:bold t :foreground "color-214")) (t (:bold t :foreground "#fda50f"))))
 '(region ((((type tty) (min-colors 256) (background dark)) (:background "color-214" :foreground "color-15")) (((background dark)) (:background "#fda50f" :foreground "#ffffff")) (((background light)) (:background "#fda50f" :foreground "#000000"))))
 '(secondary-selection ((((type tty) (class color) (min-colors 256)) (:background "yellow1")) (((type graphic) (class color) (background dark)) (:background "yellow4")) (((type graphic) (class color) (background light)) (:background "lemon chiffon")) (t (:extend t :inverse-video t))))
 '(show-paren-match ((((type tty) (min-colors 256) (background dark)) (:background "color-0" :foreground "color-10" :bold t)) (((background dark)) (:background "#000000" :foreground "#00ff00" :bold t)) (((background light)) (:background "#ffffff" :foreground "#00ff00" :bold t))))
 '(show-paren-mismatch ((((type tty) (min-colors 256) (background dark)) (:background "color-0" :foreground "color-9" :bold t)) (((background dark)) (:background "#000000" :foreground "#ff0000" :bold t)) (((background light)) (:background "#ffffff" :foreground "#ff0000" :bold t))))
 '(vertical-border ((((type tty) (min-colors 256) (background dark)) (:foreground "color-241")) (((background dark)) (:foreground "#666666")) (((background light)) (:foreground "#dddddd"))))
 '(vertico-current ((((type tty) (min-colors 256) (background dark)) (:bold t :foreground "color-15" :background "color-214")) (((background dark)) (:bold t :foreground "#ffffff" :background "#fda50f")) (((background light)) (:bold t :foreground "#000000" :background "#fda50f")))))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(column-number-mode t)
 '(cua-mode t)
 '(global-display-line-numbers-mode t)
 '(indicate-empty-lines t)
 '(line-number-mode nil)
 '(menu-bar-mode nil)
 '(scroll-bar-mode nil)
 '(size-indication-mode t)
 '(tool-bar-mode nil))
