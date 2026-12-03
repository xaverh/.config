;;; unified-theme.el --- Unified parametrized face settings (embeddable in init.el)
;;;
;;; Uses custom-set-faces so the whole file can be copied into init.el
;;; or loaded directly. Colors are defined upfront. Fonts follow the
;;; original obsidian theme (Monaspace Neon Var + Radon Var for comments).
;;;
;;; Choose the variant by setting unified-theme-variant before loading,
;;; or call (unified-theme-apply 'almond) later.
;;; Variants: almond, marble, obsidian, mies
;;;
;;; All variants use the same role structure.
;;; bg-red is always trailing, fg-yellow is always warning.
;;; Semantic colors: error, success, success-bg, changed-bg,
;;; neutral, neutral-bg, accent, accent-bg, info, info-bg,
;;; special, special-bg, note, note-bg.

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
     (trailing       . "#f4bbc7")   ; used as bg-red
     (warning        . "#704000")   ; used as fg-yellow
     (mode-line-box  . "#c9a3b4")
     (error          . "#a00040")
     (success        . "#006730")
     (success-bg     . "#aeddd4")
     (changed-bg     . "#e2daa0")
     ;; Additional semantic roles (from doric-almond)
     (neutral        . "#4e4053")
     (neutral-bg     . "#dfd9de")
     (accent         . "#3a3068")
     (accent-bg      . "#bfb4b6")
     (info           . "#203080")
     (info-bg        . "#bbcce8")
     (special        . "#800060")
     (special-bg     . "#e0c0e7")
     (note           . "#005560")
     (note-bg        . "#c2e7f8"))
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
     (trailing       . "#e3bebc")   ; used as bg-red
     (warning        . "#60400f")   ; used as fg-yellow
     (mode-line-box  . "#9a9a9a")
     (error          . "#a01010")
     (success        . "#106710")
     (success-bg     . "#b3dec2")
     (changed-bg     . "#e6d490")
     ;; Additional semantic roles (from doric-marble)
     (neutral        . "#4a4a4a")
     (neutral-bg     . "#cdcdcd")
     (accent         . "#592323")
     (accent-bg      . "#d0a0af")
     (info           . "#103077")
     (info-bg        . "#c4cfe8")
     (special        . "#700d50")
     (special-bg     . "#e2c2ef")
     (note           . "#005355")
     (note-bg        . "#c1ebe4"))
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
     (trailing       . "#5e1f20")   ; used as bg-red
     (warning        . "#c0b080")   ; used as fg-yellow
     (mode-line-box  . "#727272")
     (error          . "#eca28f")
     (success        . "#b9d0aa")
     (success-bg     . "#1f492e")
     (changed-bg     . "#504432")
     ;; Additional semantic roles (from doric-obsidian)
     (neutral        . "#bcbcbc")
     (neutral-bg     . "#3a3a3a")
     (accent         . "#f6c6f6")
     (accent-bg      . "#7f4f7f")
     (info           . "#9fbfe7")
     (info-bg        . "#223567")
     (special        . "#e9acbf")
     (special-bg     . "#603254")
     (note           . "#a0c0d0")
     (note-bg        . "#2f4f54"))
    (mies
     ;; Dark monochrome Bauhaus palette inspired by Mies.vim
     ;; Upstream colors preserved where possible (chicago* palette)
     ;; Adjusted so trailing = bg-red and warning = fg-yellow (same as other themes)
     (fg             . "#D0D0D0")   ; chicagoWhite1
     (bg             . "#121212")   ; chicagoBlack2
     (cursor         . "#D0D0D0")
     (comment        . "#767676")   ; chicagoGray3
     (prompt         . "#D0D0D0")
     (shadow         . "#949494")   ; chicagoGray4
     (highlight      . "#262626")   ; chicagoBlack4
     (region-bg      . "#49483E")   ; chicagoGray2
     (secondary-bg   . "#1c1c1c")   ; chicagoBlack3
     (trailing       . "#5F1F1F")   ; used as bg-red
     (warning        . "#D7AF00")   ; chicagoGold2
     (mode-line-box  . "#767676")   ; chicagoGray3
     (error          . "#D70000")   ; chicagoRed
     (success        . "#00af5f")   ; chicagoGreen2
     (success-bg     . "#1F3F2F")
     (changed-bg     . "#3F3A1F")
     ;; Additional semantic roles (derived from chicago palette)
     (neutral        . "#949494")   ; chicagoGray4
     (neutral-bg     . "#1c1c1c")   ; chicagoBlack3
     (accent         . "#B0B0B0")   ; chicagoGray5
     (accent-bg      . "#3E3D32")   ; chicagoGray1
     (info           . "#5F8787")   ; chicagoBlue
     (info-bg        . "#1F2F2F")
     (special        . "#8E700B")   ; chicagoGold1
     (special-bg     . "#2F2A1F")
     (note           . "#C6C6C6")   ; chicagoGray6
     (note-bg        . "#262626"))) ; chicagoBlack4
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
         (mode-line-box (funcall c 'mode-line-box))
         (error (funcall c 'error))
         (bg-red trailing)          ; always trailing
         (success (funcall c 'success))
         (success-bg (funcall c 'success-bg))
         (fg-yellow warning)        ; always warning
         (changed-bg (funcall c 'changed-bg))
         (neutral (funcall c 'neutral))
         (neutral-bg (funcall c 'neutral-bg))
         (accent (funcall c 'accent))
         (accent-bg (funcall c 'accent-bg))
         (info (funcall c 'info))
         (info-bg (funcall c 'info-bg))
         (special (funcall c 'special))
         (special-bg (funcall c 'special-bg))
         (note (funcall c 'note))
         (note-bg (funcall c 'note-bg)))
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
     `(query-replace ((t (:inherit (isearch)))))
     ;; Org faces
     `(org-level-1 ((t (:foreground ,prompt :inherit (bold) :height 1.15))))
     `(org-level-2 ((t (:foreground ,prompt :inherit (bold)))))
     `(org-level-3 ((t (:foreground ,prompt))))
     `(org-level-4 ((t (:foreground ,shadow :inherit (italic)))))
     `(org-todo ((t (:foreground ,error :inherit (bold)))))
     `(org-done ((t (:foreground ,success :inherit (bold)))))
     `(org-date ((t (:foreground ,comment :inherit (underline)))))
     `(org-link ((t (:foreground ,comment :inherit (underline)))))
     `(org-block ((t (:background ,secondary-bg))))
     `(org-block-begin-line ((t (:foreground ,shadow :background ,secondary-bg :inherit (italic)))))
     `(org-block-end-line ((t (:foreground ,shadow :background ,secondary-bg :inherit (italic)))))
     `(org-code ((t (:foreground ,shadow))))
     `(org-verbatim ((t (:foreground ,shadow :inherit (italic)))))
     `(org-quote ((t (:foreground ,shadow :inherit (italic)))))
     `(org-agenda-date ((t (:foreground ,prompt :inherit (bold)))))
     `(org-agenda-date-today ((t (:foreground ,prompt :inherit (bold) :underline t))))
     `(org-agenda-structure ((t (:foreground ,prompt))))
     `(org-scheduled ((t (:foreground ,success))))
     `(org-scheduled-today ((t (:foreground ,success :inherit (bold)))))
     `(org-warning ((t (:foreground ,fg-yellow :inherit (bold)))))
     `(org-special-keyword ((t (:foreground ,special))))
     `(org-drawer ((t (:foreground ,neutral :inherit (italic)))))
     ;; Completion faces
     `(vertico-current ((t (:background ,highlight :extend t))))
     `(vertico-group-title ((t (:foreground ,comment :inherit (bold)))))
     `(consult-line-number ((t (:foreground ,shadow))))
     `(consult-preview-line ((t (:background ,highlight))))
     `(company-tooltip ((t (:foreground ,fg :background ,secondary-bg))))
     `(company-tooltip-selection ((t (:foreground ,prompt :background ,region-bg))))
     `(company-tooltip-annotation ((t (:foreground ,shadow :inherit (italic)))))
     `(company-preview ((t (:foreground ,shadow :background ,highlight))))
     `(completions-common-part ((t (:foreground ,prompt :inherit (bold)))))
     `(completions-first-difference ((t (:foreground ,comment :inherit (bold)))))
     ;; Diff faces
     `(diff-added ((t (:foreground ,success :background ,success-bg))))
     `(diff-removed ((t (:foreground ,error :background ,bg-red))))
     `(diff-changed ((t (:foreground ,fg-yellow :background ,changed-bg))))
     `(diff-header ((t (:foreground ,prompt :inherit (bold)))))
     `(diff-file-header ((t (:foreground ,prompt :inherit (bold)))))
     `(diff-hunk-header ((t (:foreground ,shadow :background ,secondary-bg))))
     `(diff-indicator-added ((t (:foreground ,success))))
     `(diff-indicator-removed ((t (:foreground ,error))))
     `(diff-indicator-changed ((t (:foreground ,fg-yellow))))
     `(diff-context ((t (:foreground ,shadow))))
     `(diff-refine-added ((t (:background ,success-bg :inherit (bold)))))
     `(diff-refine-removed ((t (:background ,bg-red :inherit (bold)))))
     `(diff-refine-changed ((t (:background ,changed-bg :inherit (bold)))))
     ;; Additional semantic uses
     `(info-title-1 ((t (:foreground ,info :inherit (bold)))))
     `(info-title-2 ((t (:foreground ,info))))
     `(message-header-subject ((t (:foreground ,accent :inherit (bold)))))
     `(message-header-to ((t (:foreground ,accent))))
     `(diary-face ((t (:foreground ,note))))
     `(calendar-today ((t (:foreground ,info :inherit (bold)))))
     `(success ((t (:foreground ,success))))
     `(error ((t (:foreground ,error :inherit (bold))))))
    (message "Applied unified theme variant: %s" key)))

;; Apply immediately when the file is loaded / the forms are evaluated.
;; Change `unified-theme-variant' above or call (unified-theme-apply 'mies) later.
(unified-theme-apply)

(provide 'unified-theme)
;;; unified-theme.el ends here
