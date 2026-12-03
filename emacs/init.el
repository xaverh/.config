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

;;; Choose the variant by setting unified-theme-variant before loading,
;;; or call (unified-theme-apply 'almond) later.
;;; Variants: almond, marble, obsidian, mies

(defvar unified-theme-variant 'obsidian
  "Which color variant to apply: 'almond, 'marble, 'obsidian or 'mies.")

(defconst unified-theme-palettes
  '((almond
     (fg             . "#40282e")
     (bg             . "#fef8ed")
     (cursor         . "#902728")
     (comment        . "#880058")
     (prompt         . "#206038")
     (shadow         . "#6a6098")
     (highlight      . "#fee1ce")
     (region-bg      . "#cce7b4")
     (secondary-bg   . "#efe4e6")
     (trailing       . "#f4bbc7")
     (warning        . "#704000")
     (mode-line-box  . "#c9a3b4"))
    (marble
     (fg             . "#202020")
     (bg             . "#ededed")
     (cursor         . "#403030")
     (comment        . "#603d3a")
     (prompt         . "#404040")
     (shadow         . "#595959")
     (highlight      . "#e5d7c5")
     (region-bg      . "#b0b0b0")
     (secondary-bg   . "#dfdfdf")
     (trailing       . "#e3bebc")
     (warning        . "#60400f")
     (mode-line-box  . "#9a9a9a"))
    (obsidian
     (fg             . "#e7e7e7")
     (bg             . "#181818")
     (cursor         . "#eeddbb")
     (comment        . "#b59487")
     (prompt         . "#b0b0b0")
     (shadow         . "#969696")
     (highlight      . "#432f2a")
     (region-bg      . "#505050")
     (secondary-bg   . "#2f2f2f")
     (trailing       . "#5e1f20")
     (warning        . "#c0b080")
     (mode-line-box  . "#727272"))
    (mies
     ;; Dark monochrome Bauhaus palette inspired by Mies.vim
     ;; (https://github.com/jaredgorski/Mies.vim)
     (fg             . "#D0D0D0")
     (bg             . "#121212")
     (cursor         . "#D0D0D0")
     (comment        . "#767676")
     (prompt         . "#D0D0D0")
     (shadow         . "#949494")
     (highlight      . "#262626")
     (region-bg      . "#49483E")
     (secondary-bg   . "#1c1c1c")
     (trailing       . "#D70000")
     (warning        . "#D7AF00")
     (mode-line-box  . "#767676")))
  "Color palettes. Each is an alist of role symbols to hex strings.")

(defun unified-theme-color (palette key)
  "Return the color for KEY from PALETTE."
  (or (cdr (assq key palette))
      (error "Color key %s not found in palette" key)))

(defun unified-theme-apply (&optional variant)
  "Apply faces for VARIANT (or `unified-theme-variant') using `custom-set-faces'."
  (interactive
   (list (intern (completing-read "Variant: "
                                  '("almond" "marble" "obsidian" "mies")
                                  nil t nil nil
                                  (symbol-name unified-theme-variant)))))
  (let* ((key (or variant unified-theme-variant))
         (palette (alist-get key unified-theme-palettes))
         (c (lambda (k) (unified-theme-color palette k)))
         (fg (funcall c 'fg))
         (bg (funcall c 'bg))
         (cursor (funcall c 'cursor))
         (comment (funcall c 'comment))
         (prompt (funcall c 'prompt))
         (shadow (funcall c 'shadow))
         (highlight (funcall c 'highlight))
         (region-bg (funcall c 'region-bg))
         (secondary-bg (funcall c 'secondary-bg))
         (trailing (funcall c 'trailing))
         (warning (funcall c 'warning))
         (mode-line-box (funcall c 'mode-line-box)))
    (unless palette
      (error "Unknown variant: %s" key))
    (setq unified-theme-variant key)
    (custom-set-faces
     ;; Default face with Monaspace Neon Var
     `(default ((t (:family "Monaspace Neon Var"
                            :foundry "UKWN"
                            :width normal
                            :height 143
                            :weight regular
                            :slant normal
                            :underline nil
                            :overline nil
                            :extend nil
                            :strike-through nil
                            :box nil
                            :inverse-video nil
                            :foreground ,fg
                            :background ,bg
                            :stipple nil
                            :inherit nil))))
     `(cursor ((t (:background ,cursor))))
     `(fixed-pitch ((t (:family "Monospace"))))
     `(variable-pitch ((((type w32)) (:foundry "outline" :family "Arial"))
                       (t (:family "Sans Serif"))))
     `(escape-glyph ((t (:foreground ,comment))))
     `(homoglyph ((t (:foreground ,comment))))
     `(minibuffer-prompt ((t (:foreground ,prompt :inherit (bold)))))
     `(highlight ((t (:background ,highlight))))
     `(region ((t (:extend t :foreground ,prompt :background ,region-bg))))
     `(shadow ((t (:foreground ,shadow))))
     `(secondary-selection ((t (:extend t :foreground ,shadow :background ,secondary-bg))))
     `(trailing-whitespace ((t (:background ,trailing))))
     ;; Font-lock faces
     `(font-lock-bracket-face ((t (:foreground ,fg))))
     `(font-lock-builtin-face ((t (:foreground ,shadow :inherit (bold-italic)))))
     `(font-lock-comment-delimiter-face ((t (:foreground ,comment :inherit (italic)))))
     ;; Comment face uses Monaspace Radon Var
     `(font-lock-comment-face ((t (:family "Monaspace Radon Var"
                                           :foundry "UKWN"
                                           :width normal
                                           :height 143
                                           :weight regular
                                           :slant normal
                                           :foreground ,comment
                                           :inherit (italic)))))
     `(font-lock-constant-face ((t (:foreground ,fg))))
     `(font-lock-delimiter-face ((t (:foreground ,fg))))
     `(font-lock-doc-face ((t (:foreground ,shadow :inherit (italic)))))
     `(font-lock-doc-markup-face ((t (:foreground ,shadow :inherit (italic)))))
     `(font-lock-escape-face ((t (:inherit (font-lock-regexp-grouping-backslash)))))
     `(font-lock-function-call-face ((t (:foreground ,prompt))))
     `(font-lock-function-name-face ((t (:foreground ,prompt))))
     `(font-lock-keyword-face ((t (:foreground ,prompt :inherit (bold)))))
     `(font-lock-negation-char-face ((t (:foreground ,fg))))
     `(font-lock-number-face ((t (:foreground ,fg))))
     `(font-lock-misc-punctuation-face ((t (:foreground ,fg))))
     `(font-lock-operator-face ((t (:foreground ,prompt :inherit (bold)))))
     `(font-lock-preprocessor-face ((t (:foreground ,shadow :inherit (bold-italic)))))
     `(font-lock-property-name-face ((t (:inherit (font-lock-variable-name-face)))))
     `(font-lock-property-use-face ((t (:inherit (font-lock-property-name-face)))))
     `(font-lock-punctuation-face ((t (:foreground ,fg))))
     `(font-lock-regexp-grouping-backslash ((t (:foreground ,prompt :inherit (bold)))))
     `(font-lock-regexp-grouping-construct ((t (:foreground ,prompt :inherit (bold)))))
     `(font-lock-string-face ((t (:foreground ,shadow))))
     `(font-lock-type-face ((t (:foreground ,shadow :inherit (bold-italic)))))
     `(font-lock-variable-name-face ((t (:inherit (italic)))))
     `(font-lock-variable-use-face ((t (:inherit (italic)))))
     `(font-lock-warning-face ((t (:foreground ,warning :inherit (bold)))))
     ;; UI faces
     `(button ((t (:foreground ,comment :inherit (underline)))))
     `(link ((t (:foreground ,comment :inherit (underline)))))
     `(link-visited ((t (:foreground ,shadow :inherit (underline)))))
     `(fringe ((t (:foreground ,comment))))
     `(header-line ((t (:foreground ,shadow :background ,secondary-bg))))
     `(tooltip ((t (:foreground ,comment :background ,highlight))))
     `(mode-line ((t (:box (:line-width (1 . 1) :color ,mode-line-box :style nil)
                           :foreground ,prompt
                           :background ,region-bg))))
     `(mode-line-buffer-id ((t (:foreground ,prompt :inherit (bold)))))
     `(mode-line-emphasis ((t (:foreground ,prompt :inherit (bold)))))
     `(mode-line-highlight ((t (:background ,highlight))))
     `(mode-line-inactive ((t (:box (:line-width (1 . 1) :color ,mode-line-box :style nil)
                                    :foreground ,shadow
                                    :background ,secondary-bg))))
     `(isearch ((t (:foreground ,fg :background ,region-bg))))
     `(isearch-fail ((t (:inherit (underline bold)))))
     `(lazy-highlight ((t (:foreground ,shadow :inherit (underline italic)))))
     `(match ((t (:foreground ,shadow :background ,secondary-bg))))
     `(next-error ((t (:background ,highlight))))
     `(query-replace ((t (:inherit (isearch))))))
    (message "Applied unified theme variant: %s" key)))

;; Apply immediately when the file is loaded / the forms are evaluated.
;; Change `unified-theme-variant' above or call (unified-theme-apply 'mies) later.
(unified-theme-apply)

(provide 'unified-theme)
;;; unified-theme.el ends here

(use-package avy
  :ensure nil
  :config
  (setq avy-timeout-seconds 0.3))

