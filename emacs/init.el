;; -*- lexical-binding: t -*-

(defvar elpaca-installer-version 0.12)
(defvar elpaca-directory (expand-file-name "elpaca/" user-emacs-directory))
(defvar elpaca-builds-directory (expand-file-name "builds/" elpaca-directory))
(defvar elpaca-sources-directory (expand-file-name "sources/" elpaca-directory))
(defvar elpaca-order '(elpaca :repo "https://github.com/progfolio/elpaca.git"
                              :ref nil :depth 1 :inherit ignore
                              :files (:defaults "elpaca-test.el" (:exclude "extensions"))
                              :build (:not elpaca-activate)))
(let* ((repo  (expand-file-name "elpaca/" elpaca-sources-directory))
       (build (expand-file-name "elpaca/" elpaca-builds-directory))
       (order (cdr elpaca-order))
       (default-directory repo))
  (add-to-list 'load-path (if (file-exists-p build) build repo))
  (unless (file-exists-p repo)
    (make-directory repo t)
    (when (<= emacs-major-version 28) (require 'subr-x))
    (condition-case-unless-debug err
        (if-let* ((buffer (pop-to-buffer-same-window "*elpaca-bootstrap*"))
                  ((zerop (apply #'call-process `("git" nil ,buffer t "clone"
                                                  ,@(when-let* ((depth (plist-get order :depth)))
                                                      (list (format "--depth=%d" depth) "--no-single-branch"))
                                                  ,(plist-get order :repo) ,repo))))
                  ((zerop (call-process "git" nil buffer t "checkout"
                                        (or (plist-get order :ref) "--"))))
                  (emacs (concat invocation-directory invocation-name))
                  ((zerop (call-process emacs nil buffer nil "-Q" "-L" "." "--batch"
                                        "--eval" "(byte-recompile-directory \".\" 0 'force)")))
                  ((require 'elpaca))
                  ((elpaca-generate-autoloads "elpaca" repo)))
            (progn (message "%s" (buffer-string)) (kill-buffer buffer))
          (error "%s" (with-current-buffer buffer (buffer-string))))
      ((error) (warn "%s" err) (delete-directory repo 'recursive))))
  (unless (require 'elpaca-autoloads nil t)
    (require 'elpaca)
    (elpaca-generate-autoloads "elpaca" repo)
    (let ((load-source-file-function nil)) (load "./elpaca-autoloads"))))
(add-hook 'after-init-hook #'elpaca-process-queues)
(elpaca `(,@elpaca-order))

(require 'which-key)
(which-key-mode)

(ido-mode 1)
(save-place-mode 1)
(show-paren-mode 1)

(setq visible-bell nil)

(require 'uniquify)

(global-set-key (kbd "C-x C-b") #'ibuffer)
(global-set-key (kbd "M-/") #'hippie-expand)

(elpaca elpaca-use-package
  (elpaca-use-package-mode))

(use-package avy
  :ensure t
  :config
  (global-set-key (kbd "C-:") 'avy-goto-char)
  (setq avy-timeout-seconds 0.4))

(use-package meow
  :ensure t
  :demand t
  :config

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
   '("'" . meow-bounds-of-thing)
   '("[" . meow-beginning-of-thing)
   '("]" . meow-end-of-thing)
   '("a" . meow-append)
   '("A" . meow-block)
   '("b" . meow-back-word)
   '("B" . meow-back-symbol)
   '("c" . meow-change)
   '("d" . meow-kill)
   '("D" . meow-backward-delete)
   '("e" . meow-next-word)
   '("E" . meow-next-symbol)
   '("f" . meow-find)
   '("F" . meow-swap-grab)
   '("g" . meow-cancel-selection)
   '("G" . meow-grab)
   '("h" . meow-left)
   '("H" . meow-left-expand)
   '("i" . meow-insert)
   '("I" . meow-to-block)
   '("j" . meow-next)
   '("J" . meow-next-expand)
   '("k" . meow-prev)
   '("K" . meow-prev-expand)
   '("l" . meow-right)
   '("L" . meow-right-expand)
   '("m" . meow-join)
   '("n" . meow-search)
   '("o" . meow-open-below)
   '("O" . meow-open-above)
   '("p" . meow-yank)
   '("q" . meow-quit)
   '("Q" . meow-goto-line)
   '("r" . meow-replace)
   '("R" . overwrite-mode)
   '("s" . meow-inner-of-thing)
   '("t" . meow-till)
   '("u" . meow-undo)
   '("U" . meow-undo-in-selection)
   '("v" . meow-visit)
   '("V" . meow-line)
   '("w" . meow-mark-word)
   '("W" . meow-mark-symbol)
   '("x" . meow-delete)
   '("X" . avy-goto-line)
   '("y" . meow-save)
   '("Y" . meow-sync-grab)
   '("z" . meow-pop-selection)
   '("." . repeat)
   '("/" . avy-goto-char-timer)
   '("<" . beginning-of-buffer)
   '(">" . end-of-buffer)
   '("<escape>" . ignore))
  (meow-global-mode 1))

(use-package meow-tree-sitter
  :ensure t
  :after meow
  :config
  (meow-tree-sitter-register-defaults))

(use-package prettier-js
  :ensure (:host github
		 :repo "prettier/prettier-emacs"
		 :branch "main"
		 :config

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
		   (add-hook (intern (format "%s-hook" mode)) #'my/prettier-js-maybe-enable))))

(use-package vc-fossil
  :ensure t
  :defer t
  :init
  (add-to-list 'vc-handled-backends 'Fossil t))

(defun my/linux-console-p (&optional frame)
  "Return non-nil if FRAME is running on a raw Linux virtual console."
  (and (not (display-graphic-p frame))
       (string-prefix-p "linux" (or (getenv "TERM" frame) ""))))

(defun my/update-overwrite-cursor (&rest _)
  "Set a blinking cursor (underline in `overwrite-mode', block otherwise)."
  (let ((frame (selected-frame)))
    ;; 1. GUI and modern Xterm-compatible TTYs (Emacs 28+):
    ;; `blink-cursor-mode' makes Emacs emit blinking DECSCUSR codes (\e[3 q / \e[1 q)
    (setq cursor-type (if overwrite-mode 'hbar 'box))

    ;; 2. Raw Linux virtual console (Ctrl+Alt+F1..F6):
    ;; Note: Linux VT hardware/VGA cursors blink by default unless disabled via escape codes.
    (when (my/linux-console-p frame)
      (send-string-to-terminal
       (if overwrite-mode "\e[?2c" "\e[?8c")
       frame))

    (when (and (not (display-graphic-p frame))
               (not (my/linux-console-p frame)))
      (send-string-to-terminal
       (if overwrite-mode "\e[3 q" "\e[1 q") ;; \e[3 q = blinking underline, \e[1 q = blinking block
       frame))
    ))

(defun my/reset-tty-cursor ()
  "Restore the terminal cursor when leaving Emacs or suspending."
  (let ((frame (selected-frame)))
    (cond
     ((my/linux-console-p frame)
      (send-string-to-terminal "\e[?0c" frame)) ;; Reset to Linux console default
     ((not (display-graphic-p frame))
      (send-string-to-terminal "\e[0 q" frame))))) ;; Reset to terminal emulator default

;; Update when toggling overwrite-mode
(add-hook 'overwrite-mode-hook #'my/update-overwrite-cursor)

;; Update when switching buffers or windows
(add-hook 'window-buffer-change-functions #'my/update-overwrite-cursor)
(add-hook 'window-selection-change-functions #'my/update-overwrite-cursor)

;; Clean up cursor state when exiting or suspending TTY Emacs
(add-hook 'kill-emacs-hook #'my/reset-tty-cursor)
(add-hook 'suspend-hook #'my/reset-tty-cursor)
(add-hook 'suspend-resume-hook #'my/update-overwrite-cursor)

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:inherit nil :extend nil :stipple nil :inverse-video nil :box nil :strike-through nil :overline nil :underline nil :slant normal :weight regular :height 128 :width normal :family "Monaspace Neon Var" :foundry "UKWN"))))
 '(completions-common-part ((t (:weight bold :underline t))))
 '(diff-hl-change ((((type tty) (min-colors 256) (background dark)) (:background "color-214" :foreground "color-214")) (t (:background "#fda50f" :foreground "#fda50f"))))
 '(diff-hl-delete ((((type tty) (min-colors 256) (background dark)) (:background "color-9" :foreground "color-9")) (t (:background "#ff0000" :foreground "#ff0000"))))
 '(diff-hl-insert ((((type tty) (min-colors 256) (background dark)) (:background "color-10" :foreground "color-10")) (t (:background "#00ff00" :foreground "#00ff00"))))
 '(elisp-condition ((t (:foreground "red"))))
 '(eshell-ls-archive ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-backup ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-clutter ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-directory ((((type tty) (min-colors 256) (background dark)) (:foreground "color-15" :weight bold)) (((background dark)) (:foreground "#ffffff" :weight bold)) (((background light)) (:foreground "#000000" :weight bold))))
 '(eshell-ls-executable ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-missing ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-product ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-readonly ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-special ((t (:inherit eshell-ls-unreadable))))
 '(eshell-ls-symlink ((t (:inherit eshell-ls-unreadable))))
 '(eshell-prompt ((((type tty) (min-colors 256) (background dark)) (:foreground "color-15" :weight bold)) (((background dark)) (:foreground "#ffffff" :weight bold)) (((background light)) (:foreground "#000000" :weight bold))))
 '(font-lock-builtin-face ((t (:inherit font-lock-constant-face))))
 '(font-lock-comment-face ((((type tty) (min-colors 256) (background dark)) (:foreground "color-248" :italic t)) (((background dark)) (:foreground "#aaaaaa" :italic t)) (((background light)) (:foreground "#888888" :italic t))))
 '(font-lock-constant-face ((t (:weight bold))))
 '(font-lock-doc-face ((t (:inherit font-lock-comment-face))))
 '(font-lock-function-name-face ((t (:weight bold))))
 '(font-lock-keyword-face ((t nil)))
 '(font-lock-preprocessor-face ((t (:italic t))))
 '(font-lock-string-face ((((type tty) (min-colors 256) (background dark)) (:foreground "color-224")) (((background dark)) (:foreground "#a7bca4")) (((background light)) (:foreground "#3c5e2b"))))
 '(font-lock-type-face ((t (:italic t))))
 '(font-lock-variable-name-face ((t (:slant italic))))
 '(font-lock-warning-face ((((type tty) (min-colors 256) (background dark)) (:foreground "color-15" :underline (:color "color-9" :style wave))) (((background dark)) (:foreground "#ffffff" :underline (:color "#ff0000" :style wave))) (((background light)) (:foreground "#000000" :underline (:color "#ff0000" :style wave)))))
 '(fringe ((t nil)))
 '(git-gutter:added ((((type tty) (min-colors 256) (background dark)) (:background "color-10" :foreground "color-10")) (t (:background "#00ff00" :foreground "#00ff00"))))
 '(git-gutter:deleted ((((type tty) (min-colors 256) (background dark)) (:background "color-9" :foreground "color-9")) (t (:background "#ff0000" :foreground "#ff0000"))))
 '(git-gutter:modified ((((type tty) (min-colors 256) (background dark)) (:background "color-214" :foreground "color-214")) (t (:background "#fda50f" :foreground "#fda50f"))))
 '(highlight-current-line-face ((t (:inherit hl-line))))
 '(hl-line ((((type tty) (min-colors 256) (background dark)) (:background "color-235")) (((background dark)) (:background "#222222")) (((background light)) (:background "#efefef"))))
 '(ido-first-match ((t (:weight bold))))
 '(ido-only-match ((t (:weight bold))))
 '(ido-subdir ((t (:italic t))))
 '(ido-vertical-match-face ((t (:weight bold :italic nil))))
 '(ido-virtual ((((type tty) (min-colors 256) (background dark)) (:foreground "color-248")) (((background dark)) (:foreground "#aaaaaa")) (((background light)) (:foreground "#888888"))))
 '(isearch ((((type tty) (min-colors 256) (background dark)) (:background "color-248" :foreground "color-15" :weight bold)) (((background dark)) (:background "#aaaaaa" :foreground "#ffffff" :weight bold)) (((background light)) (:background "#888888" :foreground "#000000" :weight bold))))
 '(lazy-highlight ((((type tty) (min-colors 256) (background dark)) (:background "color-241" :foreground "color-15")) (((background dark)) (:background "#666666" :foreground "#ffffff")) (((background light)) (:background "#dddddd" :foreground "#000000"))))
 '(line-number ((((type tty) (min-colors 256) (background dark)) (:foreground "color-241")) (((background dark)) (:foreground "#666666")) (((background light)) (:foreground "#dddddd"))))
 '(link ((t (:underline t))))
 '(linum ((t (:inherit line-number))))
 '(minibuffer-prompt ((((type tty) (min-colors 256) (background dark)) (:weight bold :foreground "color-15")) (((background dark)) (:weight bold :foreground "#ffffff")) (((background light)) (:weight bold :foreground "#000000"))))
 '(mode-line ((((type tty) (min-colors 256) (background dark)) (:box (:line-width -1 :color "color-241") :background "color-235" :foreground "color-15")) (((background dark)) (:box (:line-width -1 :color "#666666") :background "#222222" :foreground "#ffffff")) (((background light)) (:box (:line-width -1 :color "#dddddd") :background "#efefef" :foreground "#000000"))))
 '(mode-line-inactive ((((type tty) (min-colors 256) (background dark)) (:box (:line-width -1 :color "color-241") :background "color-0" :foreground "color-241")) (((background dark)) (:box (:line-width -1 :color "#666666") :background "#000000" :foreground "#666666")) (((background light)) (:box (:line-width -1 :color "#dddddd") :background "#ffffff" :foreground "#dddddd"))))
 '(org-document-title ((((type tty) (min-colors 256) (background dark)) (:foreground "color-15")) (((background dark)) (:foreground "#ffffff")) (((background light)) (:foreground "#000000"))))
 '(org-done ((((type tty) (min-colors 256) (background dark)) (:weight bold :foreground "color-10")) (t (:weight bold :foreground "#00ff00"))))
 '(org-drawer ((((type tty) (min-colors 256) (background dark)) (:foreground "color-248")) (((background dark)) (:foreground "#aaaaaa")) (((background light)) (:foreground "#888888"))))
 '(org-headline-done ((((type tty) (min-colors 256) (background dark)) (:weight bold :foreground "color-15")) (((background dark)) (:weight bold :foreground "#ffffff")) (((background light)) (:weight bold :foreground "#000000"))))
 '(org-property-value ((((type tty) (min-colors 256) (background dark)) (:italic t :foreground "color-248")) (((background dark)) (:italic t :foreground "#aaaaaa")) (((background light)) (:italic t :foreground "#888888"))))
 '(org-special-keyword ((((type tty) (min-colors 256) (background dark)) (:weight bold :foreground "color-248")) (((background dark)) (:weight bold :foreground "#aaaaaa")) (((background light)) (:weight bold :foreground "#888888"))))
 '(org-table ((((type tty) (min-colors 256) (background dark)) (:foreground "color-248")) (((background dark)) (:foreground "#aaaaaa")) (((background light)) (:foreground "#888888"))))
 '(org-todo ((((type tty) (min-colors 256) (background dark)) (:weight bold :foreground "color-214")) (t (:weight bold :foreground "#fda50f"))))
 '(region ((((class color) (min-colors 88) (background dark)) (:extend t :background "blue4")) (((class color) (min-colors 88) (background light)) (:extend t :background "lightgoldenrod2")) (((class color) (min-colors 16) (background dark)) (:extend t :background "blue4")) (((class color) (min-colors 16) (background light)) (:extend t :background "lightgoldenrod2")) (((class color) (min-colors 8)) (:extend t :background "blue4" :foreground "white")) (((type tty) (class mono)) (:inverse-video t)) (t (:extend t :background "gray"))))
 '(secondary-selection ((((type tty) (class color) (min-colors 256)) (:background "yellow1")) (((type graphic) (class color) (background dark)) (:background "yellow4")) (((type graphic) (class color) (background light)) (:background "lemon chiffon")) (t (:extend t :inverse-video t))))
 '(show-paren-match ((((type tty) (min-colors 256) (background dark)) (:background "color-0" :foreground "color-10" :weight bold)) (((background dark)) (:background "#000000" :foreground "#00ff00" :weight bold)) (((background light)) (:background "#ffffff" :foreground "#00ff00" :weight bold))))
 '(show-paren-mismatch ((((type tty) (min-colors 256) (background dark)) (:background "color-0" :foreground "color-9" :weight bold)) (((background dark)) (:background "#000000" :foreground "#ff0000" :weight bold)) (((background light)) (:background "#ffffff" :foreground "#ff0000" :weight bold))))
 '(vertical-border ((((type tty) (min-colors 256) (background dark)) (:foreground "color-241")) (((background dark)) (:foreground "#666666")) (((background light)) (:foreground "#dddddd"))))
 '(vertico-current ((((type tty) (min-colors 256) (background dark)) (:weight bold :foreground "color-15" :background "color-214")) (((background dark)) (:weight bold :foreground "#ffffff" :background "#fda50f")) (((background light)) (:weight bold :foreground "#000000" :background "#fda50f")))))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(apropos-do-all t)
 '(column-number-mode t)
 '(completion-ignore-case t t)
 '(cua-mode t)
 '(ediff-window-setup-function 'ediff-setup-windows-plain)
 '(frame-inhibit-implied-resize t)
 '(history-delete-duplicates t)
 '(history-length 1024)
 '(ido-enable-flex-matching t)
 '(indicate-empty-lines t)
 '(menu-bar-mode nil)
 '(mouse-yank-at-point t)
 '(package-selected-packages '(avy meow meow-tree-sitter))
 '(read-buffer-completion-ignore-case t)
 '(read-file-name-completion-ignore-case t)
 '(recentf-auto-cleanup 300)
 '(recentf-max-menu-items 100)
 '(recentf-max-saved-items 128)
 '(recentf-mode t)
 '(require-final-newline t)
 '(save-interprogram-paste-before-kill t)
 '(savehist-mode t)
 '(scroll-bar-mode nil)
 '(search-default-mode t)
 '(size-indication-mode t))

