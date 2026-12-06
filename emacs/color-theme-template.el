;;; color-theme-template.el --- Template using customize-set-face for all doric-themes faces
;;;
;;; Color constants defined at the top. Edit the hex values, then the faces will use them.
;;; Generated from https://github.com/protesilaos/doric-themes face groups.
;;;

;; --- Color constants (edit these) ---

(defvar my-cursor "#902728")
(defvar my-bg-main "#fef8ed")
(defvar my-fg-main "#40282e")
(defvar my-border "#c9a3b4")
(defvar my-bg-shadow-subtle "#efe4e6")
(defvar my-fg-shadow-subtle "#6a6098")
(defvar my-bg-neutral "#dfd9de")
(defvar my-fg-neutral "#4e4053")
(defvar my-bg-shadow-intense "#cce7b4")
(defvar my-fg-shadow-intense "#206038")
(defvar my-bg-accent-primary "#fee1ce")
(defvar my-fg-accent-primary "#880058")
(defvar my-bg-accent-secondary "#bfb4b6")
(defvar my-fg-accent-secondary "#3a3068")
(defvar my-fg-red "#a00040")
(defvar my-fg-green "#006730")
(defvar my-fg-yellow "#704000")
(defvar my-fg-blue "#203080")
(defvar my-fg-magenta "#800060")
(defvar my-fg-cyan "#005560")
(defvar my-bg-red "#f4bbc7")
(defvar my-bg-green "#aeddd4")
(defvar my-bg-yellow "#e2daa0")
(defvar my-bg-blue "#bbcce8")
(defvar my-bg-magenta "#e0c0e7")
(defvar my-bg-cyan "#c2e7f8")

;; Helper to get color
(defun my-color (key)
  (symbol-value (intern (concat "my-" (symbol-name key)))))

;; --- Apply faces ---

(defun my-theme-apply ()
  "Apply all faces using the color constants above."
  (interactive)
  ;; doric-themes-selection-faces
  (customize-set-face 'consult-highlight-mark
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'consult-highlight-match
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'consult-preview-insertion
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'elisp-symbol-at-mouse
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'header-line-highlight
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'highlight
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'hl-line
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'icomplete-selected-match
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'ido-first-match
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'magit-diff-file-heading-selection
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'markdown-highlighting-face
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'mode-line-highlight
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'next-error
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'proced-marked
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'pulse-highlight-start-face
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'rectangle-preview
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'shr-selected-link
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'speedbar-highlight-face
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'tab-bar-tab-highlight
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'tab-line-highlight
    `((t (:background ,my-bg-accent-primary))))

  (customize-set-face 'vertico-current
    `((t (:background ,my-bg-accent-primary))))

  ;; doric-themes-intense-shadow-faces
  (customize-set-face 'avy-lead-face
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'avy-lead-face-0
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'avy-lead-face-1
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'avy-lead-face-2
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'blink-matching-paren-offscreen
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'company-template-field
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'company-tooltip-scrollbar-thumb
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'company-tooltip-selection
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'corfu-current
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'eldoc-highlight-function-argument
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'eww-form-file
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'eww-form-submit
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'geiser-font-lock-autodoc-current-arg
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'git-gutter:unchanged
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'gnus-summary-cancelled
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'lsp-signature-highlight-function-argument
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'magit-blame-highlight
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'magit-diff-lines-boundary
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'org-agenda-clocking
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'region
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'speedbar-separator-face
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  (customize-set-face 'substitute-match
    `((t (:foreground ,my-fg-shadow-intense :background ,my-bg-shadow-intense))))

  ;; doric-themes-intense-shadow-foreground-only-faces
  (customize-set-face 'denote-faces-date
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'denote-faces-day
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'denote-faces-hour
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'denote-faces-minute
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'denote-faces-month
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'denote-faces-second
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'denote-faces-time
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'denote-faces-year
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'diredfl-date-time
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'display-time-date-and-time
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'ediff-current-diff-Ancestor
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'elfeed-search-date-face
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'elisp-defmacro
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'elisp-defun
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'elisp-function
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'epa-field-body
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'epa-field-name
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'erc-keyword-face
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eshell-ls-readonly
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-lock-function-call-face
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-lock-function-name-face
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'haskell-constructor-face
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'magit-log-date
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'marginalia-date
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'message-header-cc
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'message-header-other
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'mm-uu-extract
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'notmuch-search-date
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'org-agenda-calendar-daterange
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'org-agenda-column-dateline
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'org-date
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'org-sexp-date
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'proced-time-colon
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'rcirc-timestamp
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'vc-state-base
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'vc-up-to-date-state
    `((t (:foreground ,my-fg-shadow-intense))))

  (customize-set-face 'ztreep-diff-header-small-face
    `((t (:foreground ,my-fg-shadow-intense))))

  ;; doric-themes-subtle-shadow-faces
  (customize-set-face 'company-tooltip-scrollbar-track
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'consult-preview-line
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'corfu-popupinfo
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'edebug-enabled-breakpoint
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'ediff-even-diff-A
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'ediff-even-diff-Ancestor
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'ediff-even-diff-B
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'ediff-even-diff-C
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'ediff-odd-diff-A
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'ediff-odd-diff-Ancestor
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'ediff-odd-diff-B
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'ediff-odd-diff-C
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'elisp-unknown-call
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'eww-form-checkbox
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'eww-form-select
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'eww-form-text
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'eww-form-textarea
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'git-gutter:separator
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'header-line
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'header-line-inactive
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'magit-blame-heading
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'magit-blame-margin
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'match
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'menu
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'message-separator
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'mu4e-region-code
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'org-agenda-restriction-lock
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'org-clock-overlay
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'secondary-selection
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'show-paren-match-expression
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'shr-mark
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'tab-bar
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'tab-line
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'tool-bar
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'vc-dir-status-ignored
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'widget-documentation
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'widget-field
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'widget-inactive
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'widget-single-line-field
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'widget-unselected
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  (customize-set-face 'xref-match
    `((t (:foreground ,my-fg-shadow-subtle :background ,my-bg-shadow-subtle))))

  ;; doric-themes-subtle-shadow-foreground-only-faces
  (customize-set-face 'all-the-icons-blue-alt
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-completion-dir-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-cyan
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-cyan-alt
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dblue
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dcyan
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dgreen
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dired-dir-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dmaroon
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dorange
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dpink
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dpurple
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dred
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dsilver
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-dyellow
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-green
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-ibuffer-dir-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-ibuffer-file-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-ibuffer-mode-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-ibuffer-size-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-lblue
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-lcyan
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-lgreen
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-lmaroon
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-lorange
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-lpink
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-lpurple
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-lred
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-lsilver
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-lyellow
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-maroon
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-orange
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-pink
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-purple
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-purple-alt
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-red
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-red-alt
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-silver
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'all-the-icons-yellow
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'avy-background-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'aw-background-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'breadcrumb-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'calendar-weekend-header
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'change-log-email
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'change-log-name
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'compilation-column-number
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'compilation-line-number
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'consult-grep-context
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'consult-help
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'consult-line-number
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'consult-line-number-prefix
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'consult-line-number-wrapped
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'consult-narrow-indicator
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'corfu-deprecated
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-documentation
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'denote-faces-delimiter
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'denote-faces-extension
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'denote-faces-time-delimiter
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diff-context
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'dired-ignored
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-compressed-file-suffix
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-dir-priv
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-file-suffix
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-ignored-file-name
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-link-priv
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-no-priv
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-other-priv
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-rare-priv
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-read-priv
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-tagged-autofile-name
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diredfl-write-priv
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'edebug-disabled-breakpoint
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elfeed-search-title-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'epa-validity-disabled
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'erc-direct-msg-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'erc-fill-wrap-merge-indicator-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'erc-fool-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'eshell-ls-unreadable
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'file-name-shadow
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-latex-sedate-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-latex-string-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-latex-verbatim-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-lock-string-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-splash
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-summary-high-ancient
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-summary-high-read
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-summary-low-ancient
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-summary-low-read
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-summary-normal-ancient
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-summary-normal-read
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'hexl-ascii-region
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'icomplete-vertical-unselected-prefix-indicator-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'line-number
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-diff-context
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-log-author
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-log-graph
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-documentation
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-file-name
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-file-priv-no
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-file-priv-other
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-file-priv-rare
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-file-priv-read
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-file-priv-write
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-function
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-installed
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-lighter
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-list
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-mode
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-modified
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-null
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-number
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-off
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-on
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-size
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-string
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-symbol
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-true
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-type
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-value
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-version
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'message-header-newsgroups
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'message-header-xheader
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'mu4e-header-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'mu4e-thread-fold-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-blue
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-blue-alt
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-completion-dir-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-cyan
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-cyan-alt
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dblue
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dcyan
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dgreen
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dired-dir-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dmaroon
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dorange
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dpink
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dpurple
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dred
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dsilver
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-dyellow
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-green
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-ibuffer-dir-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-ibuffer-file-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-ibuffer-mode-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-ibuffer-size-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-lblue
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-lcyan
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-lgreen
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-lmaroon
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-lorange
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-lpink
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-lpurple
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-lred
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-lsilver
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-lyellow
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-maroon
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-orange
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-pink
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-purple
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-purple-alt
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-red
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-red-alt
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-silver
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nerd-icons-yellow
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'notmuch-crypto-part-header
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'notmuch-search-count
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'notmuch-search-non-matching-authors
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'notmuch-tag-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'notmuch-tree-match-tag-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'notmuch-tree-no-match-date-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'notmuch-tree-no-match-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-column
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-special-keyword
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-tag
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-time-grid
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-upcoming-deadline
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-upcoming-distant-deadline
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'proced-executable
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'proced-interruptible-sleep-status-code
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'proced-mem
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'shadow
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'so-long-mode-line-inactive
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'tab-bar-tab-group-inactive
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'tab-bar-tab-ungrouped
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'transient-inactive-argument
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'transient-inactive-value
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'transient-unreachable
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'transient-unreachable-key
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'vc-ignored-state
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'vertico-multiline
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'window-divider
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'window-divider-first-pixel
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'window-divider-last-pixel
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'xref-line-number
    `((t (:foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ztreep-expand-sign-face
    `((t (:foreground ,my-fg-shadow-subtle))))

  ;; doric-themes-accent-foreground-only-faces
  (customize-set-face 'dired-directory
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'diredfl-dir-name
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'diredfl-exec-priv
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'diredfl-executable-tag
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'elfeed-search-feed-face
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'epa-validity-high
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'erc-input-face
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'erc-timestamp-face
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'escape-glyph
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'eshell-ls-executable
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'eshell-ls-special
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'font-latex-math-face
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'font-latex-script-char-face
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'gnus-server-agent
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'gnus-server-cloud-host
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'hexl-address-region
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'homoglyph
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'ido-subdir
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'log-view-message
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'magit-hash
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'marginalia-file-priv-exec
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'notmuch-search-flagged-face
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'notmuch-search-matching-authors
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'notmuch-tree-match-author-face
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-scheduled-previously
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-table-row
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-warning
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'package-status-installed
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'proced-pgrp
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'proced-pid
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'proced-ppid
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'proced-sess
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'speedbar-directory-face
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'tab-line-close-highlight
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'which-key-command-description-face
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'widget-button
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'widget-button-pressed
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'woman-addition
    `((t (:foreground ,my-fg-accent-primary))))

  (customize-set-face 'ztreep-node-face
    `((t (:foreground ,my-fg-accent-primary))))

  ;; doric-themes-bold-accent-foreground-only-faces
  (customize-set-face 'erc-command-indicator-face
    `((t (:foreground ,my-fg-accent-primary :weight bold))))

  (customize-set-face 'magit-branch-local
    `((t (:foreground ,my-fg-accent-primary :weight bold))))

  (customize-set-face 'magit-branch-remote
    `((t (:foreground ,my-fg-accent-primary :weight bold))))

  (customize-set-face 'magit-branch-remote-head
    `((t (:foreground ,my-fg-accent-primary :weight bold))))

  (customize-set-face 'magit-branch-upstream
    `((t (:foreground ,my-fg-accent-primary :weight bold))))

  (customize-set-face 'magit-diff-file-heading
    `((t (:foreground ,my-fg-accent-primary :weight bold))))

  (customize-set-face 'notmuch-tag-unread
    `((t (:foreground ,my-fg-accent-primary :weight bold))))

  (customize-set-face 'org-document-title
    `((t (:foreground ,my-fg-accent-primary :weight bold))))

  (customize-set-face 'org-imminent-deadline
    `((t (:foreground ,my-fg-accent-primary :weight bold))))

  ;; doric-themes-main-foreground-only-faces
  (customize-set-face 'breadcrumb-imenu-crumbs-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'breadcrumb-project-base-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'breadcrumb-project-crumbs-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'c-annotation-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'change-log-function
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'child-frame-border
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'consult-bookmark
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'consult-buffer
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'consult-file
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'denote-faces-prompt-current-name
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'denote-faces-title
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'dictionary-word-definition-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'dired-mark
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'dired-perm-write
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'dired-set-id
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'dired-special
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'diredfl-autofile-name
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'diredfl-compressed-file-name
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'diredfl-file-name
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'diredfl-number
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'elisp-completion-category-definition
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'elisp-feature
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'epa-mark
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'epa-validity-low
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'epa-validity-medium
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'eww-valid-certificate
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'font-lock-bracket-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'font-lock-constant-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'font-lock-delimiter-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'font-lock-misc-punctuation-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'font-lock-negation-char-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'font-lock-number-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'font-lock-punctuation-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'gnus-server-opened
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'gnus-summary-high-undownloaded
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'gnus-summary-high-unread
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'gnus-summary-low-undownloaded
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'gnus-summary-low-unread
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'gnus-summary-normal-undownloaded
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'gnus-summary-normal-unread
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'gnus-summary-selected
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'icomplete-vertical-selected-prefix-indicator-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'icon
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ido-only-match
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'kmacro-menu-flagged
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'kmacro-menu-mark
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'kmacro-menu-marked
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'log-edit-unknown-header
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'log-view-commit-body
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-bisect-bad
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-bisect-good
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-bisect-skip
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-cherry-equivalent
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-reflog-amend
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-reflog-checkout
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-reflog-cherry-pick
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-reflog-commit
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-reflog-merge
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-reflog-other
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-reflog-rebase
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-reflog-remote
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-reflog-reset
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-sequence-done
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-sequence-drop
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-sequence-exec
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-sequence-head
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-sequence-onto
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-sequence-part
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-sequence-pick
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-sequence-stop
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'marginalia-archive
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'marginalia-char
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'marginalia-file-owner
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'message-signature-separator
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'minibuffer-depth-indicator
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'mm-command-output
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'mouse
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'mouse-drag-and-drop-region
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'next-error-message
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'nobreak-hyphen
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-archived
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-default
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-document-info
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-mode-line-clock
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-scheduled
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-scheduled-today
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'package-status-available
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'package-status-built-in
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'package-status-dependency
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'package-status-external
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'package-status-from-source
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'package-status-new
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'proced-cpu
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'proced-mark
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'proced-memory-low-usage
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'proced-memory-medium-usage
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'proced-user
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'sgml-namespace
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'shortdoc-section
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'speedbar-file-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tabulated-list-fake-header
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'vc-dir-directory
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'vc-dir-file
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'vc-dir-header-value
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'vc-dir-mark-indicator
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'vc-dir-status-up-to-date
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'vtable
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'which-key-highlighted-command-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'which-key-note-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ztreep-leaf-face
    `((t (:foreground ,my-fg-main))))

  ;; doric-themes-bold-faces
  (customize-set-face 'Man-overstrike
    `((t (:weight bold))))

  (customize-set-face 'bookmark-face
    `((t (:weight bold))))

  (customize-set-face 'bookmark-menu-bookmark
    `((t (:weight bold))))

  (customize-set-face 'breadcrumb-imenu-leaf-face
    `((t (:weight bold))))

  (customize-set-face 'breadcrumb-project-leaf-face
    `((t (:weight bold))))

  (customize-set-face 'buffer-menu-buffer
    `((t (:weight bold))))

  (customize-set-face 'calendar-month-header
    `((t (:weight bold))))

  (customize-set-face 'change-log-file
    `((t (:weight bold))))

  (customize-set-face 'circe-prompt-face
    `((t (:weight bold))))

  (customize-set-face 'comint-highlight-prompt
    `((t (:weight bold))))

  (customize-set-face 'company-tooltip-quick-access
    `((t (:weight bold))))

  (customize-set-face 'company-tooltip-quick-access-selection
    `((t (:weight bold))))

  (customize-set-face 'compilation-info
    `((t (:weight bold))))

  (customize-set-face 'compilation-mode-line-exit
    `((t (:weight bold))))

  (customize-set-face 'compilation-mode-line-fail
    `((t (:weight bold))))

  (customize-set-face 'compilation-mode-line-run
    `((t (:weight bold))))

  (customize-set-face 'compilation-warning
    `((t (:weight bold))))

  (customize-set-face 'consult-async-failed
    `((t (:weight bold))))

  (customize-set-face 'consult-async-finished
    `((t (:weight bold))))

  (customize-set-face 'consult-async-running
    `((t (:weight bold))))

  (customize-set-face 'consult-async-split
    `((t (:weight bold))))

  (customize-set-face 'css-property
    `((t (:weight bold))))

  (customize-set-face 'custom-face-tag
    `((t (:weight bold))))

  (customize-set-face 'custom-group-subtitle
    `((t (:weight bold))))

  (customize-set-face 'custom-group-tag
    `((t (:weight bold))))

  (customize-set-face 'custom-group-tag-1
    `((t (:weight bold))))

  (customize-set-face 'custom-variable-button
    `((t (:weight bold))))

  (customize-set-face 'custom-variable-obsolete
    `((t (:weight bold))))

  (customize-set-face 'custom-variable-tag
    `((t (:weight bold))))

  (customize-set-face 'denote-faces-keywords
    `((t (:weight bold))))

  (customize-set-face 'denote-faces-signature
    `((t (:weight bold))))

  (customize-set-face 'denote-faces-subdirectory
    `((t (:weight bold))))

  (customize-set-face 'dictionary-button-face
    `((t (:weight bold))))

  (customize-set-face 'diff-nonexistent
    `((t (:weight bold))))

  (customize-set-face 'ediff-fine-diff-Ancestor
    `((t (:weight bold))))

  (customize-set-face 'edmacro-label
    `((t (:weight bold))))

  (customize-set-face 'elfeed-log-debug-level-face
    `((t (:weight bold))))

  (customize-set-face 'elfeed-log-error-level-face
    `((t (:weight bold))))

  (customize-set-face 'elfeed-log-info-level-face
    `((t (:weight bold))))

  (customize-set-face 'elfeed-log-warn-level-face
    `((t (:weight bold))))

  (customize-set-face 'elisp-macro
    `((t (:weight bold))))

  (customize-set-face 'elisp-special-form
    `((t (:weight bold))))

  (customize-set-face 'erc-bold-face
    `((t (:weight bold))))

  (customize-set-face 'erc-nick-default-face
    `((t (:weight bold))))

  (customize-set-face 'erc-pal-face
    `((t (:weight bold))))

  (customize-set-face 'erc-prompt-face
    `((t (:weight bold))))

  (customize-set-face 'eshell-ls-archive
    `((t (:weight bold))))

  (customize-set-face 'eshell-ls-backup
    `((t (:weight bold))))

  (customize-set-face 'eshell-ls-clutter
    `((t (:weight bold))))

  (customize-set-face 'eshell-ls-directory
    `((t (:weight bold))))

  (customize-set-face 'eshell-ls-missing
    `((t (:weight bold))))

  (customize-set-face 'eshell-ls-product
    `((t (:weight bold))))

  (customize-set-face 'eshell-prompt
    `((t (:weight bold))))

  (customize-set-face 'font-latex-bold-face
    `((t (:weight bold))))

  (customize-set-face 'font-latex-sectioning-0-face
    `((t (:weight bold))))

  (customize-set-face 'font-latex-sectioning-1-face
    `((t (:weight bold))))

  (customize-set-face 'font-latex-sectioning-2-face
    `((t (:weight bold))))

  (customize-set-face 'font-latex-sectioning-3-face
    `((t (:weight bold))))

  (customize-set-face 'font-latex-sectioning-4-face
    `((t (:weight bold))))

  (customize-set-face 'font-latex-sectioning-5-face
    `((t (:weight bold))))

  (customize-set-face 'font-latex-slide-title-face
    `((t (:weight bold))))

  (customize-set-face 'font-lock-keyword-face
    `((t (:weight bold))))

  (customize-set-face 'font-lock-operator-face
    `((t (:weight bold))))

  (customize-set-face 'font-lock-regexp-grouping-backslash
    `((t (:weight bold))))

  (customize-set-face 'font-lock-regexp-grouping-construct
    `((t (:weight bold))))

  (customize-set-face 'geiser-font-lock-repl-prompt
    `((t (:weight bold))))

  (customize-set-face 'gnus-emphasis-bold
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-mail-1
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-mail-2
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-mail-3
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-mail-low
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-news-1
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-news-2
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-news-3
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-news-4
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-news-5
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-news-6
    `((t (:weight bold))))

  (customize-set-face 'gnus-group-news-low
    `((t (:weight bold))))

  (customize-set-face 'gnus-header-content
    `((t (:weight bold))))

  (customize-set-face 'gnus-header-from
    `((t (:weight bold))))

  (customize-set-face 'gnus-header-newsgroups
    `((t (:weight bold))))

  (customize-set-face 'gnus-header-subject
    `((t (:weight bold))))

  (customize-set-face 'gnus-server-cloud
    `((t (:weight bold))))

  (customize-set-face 'gnus-summary-high-ticked
    `((t (:weight bold))))

  (customize-set-face 'gnus-summary-low-ticked
    `((t (:weight bold))))

  (customize-set-face 'gnus-summary-normal-ticked
    `((t (:weight bold))))

  (customize-set-face 'grep-heading
    `((t (:weight bold))))

  (customize-set-face 'help-for-help-header
    `((t (:weight bold))))

  (customize-set-face 'ibuffer-filter-group-name
    `((t (:weight bold))))

  (customize-set-face 'ibuffer-title
    `((t (:weight bold))))

  (customize-set-face 'icomplete-first-match
    `((t (:weight bold))))

  (customize-set-face 'indium-repl-prompt-face
    `((t (:weight bold))))

  (customize-set-face 'info-header-node
    `((t (:weight bold))))

  (customize-set-face 'info-index-match
    `((t (:weight bold))))

  (customize-set-face 'info-menu-header
    `((t (:weight bold))))

  (customize-set-face 'info-menu-star
    `((t (:weight bold))))

  (customize-set-face 'info-title-1
    `((t (:weight bold))))

  (customize-set-face 'info-title-2
    `((t (:weight bold))))

  (customize-set-face 'info-title-3
    `((t (:weight bold))))

  (customize-set-face 'info-title-4
    `((t (:weight bold))))

  (customize-set-face 'keycast-command
    `((t (:weight bold))))

  (customize-set-face 'log-edit-summary
    `((t (:weight bold))))

  (customize-set-face 'magit-mode-line-process
    `((t (:weight bold))))

  (customize-set-face 'magit-process-ok
    `((t (:weight bold))))

  (customize-set-face 'magit-signature-good
    `((t (:weight bold))))

  (customize-set-face 'magit-tag
    `((t (:weight bold))))

  (customize-set-face 'message-header-subject
    `((t (:weight bold))))

  (customize-set-face 'message-header-to
    `((t (:weight bold))))

  (customize-set-face 'minibuffer-prompt
    `((t (:weight bold))))

  (customize-set-face 'mode-line-buffer-id
    `((t (:weight bold))))

  (customize-set-face 'mode-line-emphasis
    `((t (:weight bold))))

  (customize-set-face 'org-agenda-structure
    `((t (:weight bold))))

  (customize-set-face 'proced-emacs-pid
    `((t (:weight bold))))

  (customize-set-face 'proced-sort-header
    `((t (:weight bold))))

  (customize-set-face 'rcirc-other-nick
    `((t (:weight bold))))

  (customize-set-face 'rcirc-prompt
    `((t (:weight bold))))

  (customize-set-face 'reb-regexp-grouping-backslash
    `((t (:weight bold))))

  (customize-set-face 'reb-regexp-grouping-construct
    `((t (:weight bold))))

  (customize-set-face 'sh-escaped-newline
    `((t (:weight bold))))

  (customize-set-face 'sh-quoted-exec
    `((t (:weight bold))))

  (customize-set-face 'shortdoc-heading
    `((t (:weight bold))))

  (customize-set-face 'shr-h1
    `((t (:weight bold))))

  (customize-set-face 'shr-h2
    `((t (:weight bold))))

  (customize-set-face 'shr-h3
    `((t (:weight bold))))

  (customize-set-face 'shr-h4
    `((t (:weight bold))))

  (customize-set-face 'shr-h5
    `((t (:weight bold))))

  (customize-set-face 'shr-h6
    `((t (:weight bold))))

  (customize-set-face 'slime-repl-prompt-face
    `((t (:weight bold))))

  (customize-set-face 'sly-mrepl-prompt-face
    `((t (:weight bold))))

  (customize-set-face 'so-long-mode-line-active
    `((t (:weight bold))))

  (customize-set-face 'speedbar-button-face
    `((t (:weight bold))))

  (customize-set-face 'telega-chat-prompt
    `((t (:weight bold))))

  (customize-set-face 'texinfo-heading
    `((t (:weight bold))))

  (customize-set-face 'trashed-directory
    `((t (:weight bold))))

  (customize-set-face 'vc-conflict-state
    `((t (:weight bold))))

  (customize-set-face 'vc-dir-header
    `((t (:weight bold))))

  (customize-set-face 'vc-dir-key-binding-hint-label
    `((t (:weight bold))))

  (customize-set-face 'vc-dir-status-warning
    `((t (:weight bold))))

  (customize-set-face 'vc-locked-state
    `((t (:weight bold))))

  (customize-set-face 'vc-missing-state
    `((t (:weight bold))))

  (customize-set-face 'vc-needs-update-state
    `((t (:weight bold))))

  (customize-set-face 'vc-removed-state
    `((t (:weight bold))))

  (customize-set-face 'which-func
    `((t (:weight bold))))

  (customize-set-face 'woman-bold
    `((t (:weight bold))))

  (customize-set-face 'world-clock-label
    `((t (:weight bold))))

  (customize-set-face 'xref-file-header
    `((t (:weight bold))))

  (customize-set-face 'ztreep-diff-header-face
    `((t (:weight bold))))

  (customize-set-face 'ztreep-header-face
    `((t (:weight bold))))

  ;; doric-themes-bold-intense-faces
  (customize-set-face 'change-log-list
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'dired-header
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'diredfl-dir-heading
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'elfeed-search-unread-count-face
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'elfeed-search-unread-title-face
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'elisp-throw-tag
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'erc-action-face
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'git-commit-summary
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'gnus-header-name
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'line-number-current-line
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'log-edit-header
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'magit-branch-current
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'magit-section-heading
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'markdown-header-face-1
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'markdown-header-face-2
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'markdown-header-face-3
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'markdown-header-face-4
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'markdown-header-face-5
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'markdown-header-face-6
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'markdown-metadata-key-face
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'message-header-name
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'notmuch-crypto-decryption
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'notmuch-crypto-signature-bad
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'notmuch-crypto-signature-good
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'notmuch-crypto-signature-good-key
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'notmuch-crypto-signature-unknown
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-agenda-current-time
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-agenda-date
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-agenda-filter-category
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-agenda-filter-effort
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-agenda-filter-regexp
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-agenda-filter-tags
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-level-1
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-level-2
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-level-3
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-level-4
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-level-5
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-level-6
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-level-7
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-level-8
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-table-header
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-tag-group
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'org-target
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'outline-1
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'outline-2
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'outline-3
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'outline-4
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'outline-5
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'outline-6
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'outline-7
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'outline-8
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'package-help-section-name
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  (customize-set-face 'transient-heading
    `((t (:foreground ,my-fg-shadow-intense :weight bold))))

  ;; doric-themes-bold-italic-faces
  (customize-set-face 'aw-key-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'change-log-conditionals
    `((t (:weight bold :slant italic))))

  (customize-set-face 'comint-highlight-input
    `((t (:weight bold :slant italic))))

  (customize-set-face 'compilation-error
    `((t (:weight bold :slant italic))))

  (customize-set-face 'completions-group-title
    `((t (:weight bold :slant italic))))

  (customize-set-face 'confusingly-reordered
    `((t (:weight bold :slant italic))))

  (customize-set-face 'consult-imenu-prefix
    `((t (:weight bold :slant italic))))

  (customize-set-face 'consult-key
    `((t (:weight bold :slant italic))))

  (customize-set-face 'css-proprietary-property
    `((t (:weight bold :slant italic))))

  (customize-set-face 'css-selector
    `((t (:weight bold :slant italic))))

  (customize-set-face 'custom-changed
    `((t (:weight bold :slant italic))))

  (customize-set-face 'custom-invalid
    `((t (:weight bold :slant italic))))

  (customize-set-face 'dictionary-word-entry-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'diff-error
    `((t (:weight bold :slant italic))))

  (customize-set-face 'diff-file-header
    `((t (:weight bold :slant italic))))

  (customize-set-face 'dired-warning
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elfeed-search-filter-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-ampersand
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-condition
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-defcharset
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-defcoding
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-defface
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-deficon
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-defoclosure
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-function-property-declaration
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-major-mode-name
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-nnoo-backend
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-rx
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-shorthand-font-lock-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-slot
    `((t (:weight bold :slant italic))))

  (customize-set-face 'elisp-symbol-role-definition
    `((t (:weight bold :slant italic))))

  (customize-set-face 'erc-current-nick-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'erc-my-nick-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'erc-my-nick-prefix-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'eww-invalid-certificate
    `((t (:weight bold :slant italic))))

  (customize-set-face 'font-lock-builtin-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'font-lock-preprocessor-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'font-lock-type-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'git-commit-comment-action
    `((t (:weight bold :slant italic))))

  (customize-set-face 'git-commit-comment-branch-local
    `((t (:weight bold :slant italic))))

  (customize-set-face 'git-commit-comment-branch-remote
    `((t (:weight bold :slant italic))))

  (customize-set-face 'git-commit-comment-heading
    `((t (:weight bold :slant italic))))

  (customize-set-face 'gnus-emphasis-bold-italic
    `((t (:weight bold :slant italic))))

  (customize-set-face 'gnus-server-denied
    `((t (:weight bold :slant italic))))

  (customize-set-face 'ibuffer-locked-buffer
    `((t (:weight bold :slant italic))))

  (customize-set-face 'ido-indicator
    `((t (:weight bold :slant italic))))

  (customize-set-face 'info-header-xref
    `((t (:weight bold :slant italic))))

  (customize-set-face 'line-number-major-tick
    `((t (:weight bold :slant italic))))

  (customize-set-face 'magit-branch-warning
    `((t (:weight bold :slant italic))))

  (customize-set-face 'magit-process-ng
    `((t (:weight bold :slant italic))))

  (customize-set-face 'magit-signature-bad
    `((t (:weight bold :slant italic))))

  (customize-set-face 'marginalia-file-priv-dir
    `((t (:weight bold :slant italic))))

  (customize-set-face 'marginalia-key
    `((t (:weight bold :slant italic))))

  (customize-set-face 'message-mml
    `((t (:weight bold :slant italic))))

  (customize-set-face 'org-agenda-dimmed-todo-face
    `((t (:weight bold :slant italic))))

  (customize-set-face 'org-macro
    `((t (:weight bold :slant italic))))

  (customize-set-face 'org-mode-line-clock-overrun
    `((t (:weight bold :slant italic))))

  (customize-set-face 'package-status-avail-obso
    `((t (:weight bold :slant italic))))

  (customize-set-face 'package-status-disabled
    `((t (:weight bold :slant italic))))

  (customize-set-face 'package-status-held
    `((t (:weight bold :slant italic))))

  (customize-set-face 'package-status-incompat
    `((t (:weight bold :slant italic))))

  (customize-set-face 'package-status-unsigned
    `((t (:weight bold :slant italic))))

  (customize-set-face 'proced-memory-high-usage
    `((t (:weight bold :slant italic))))

  (customize-set-face 'proced-run-status-code
    `((t (:weight bold :slant italic))))

  (customize-set-face 'proced-uninterruptible-sleep-status-code
    `((t (:weight bold :slant italic))))

  (customize-set-face 'rcirc-bright-nick
    `((t (:weight bold :slant italic))))

  (customize-set-face 'rcirc-track-keyword
    `((t (:weight bold :slant italic))))

  (customize-set-face 'smerge-markers
    `((t (:weight bold :slant italic))))

  (customize-set-face 'tab-line-tab-modified
    `((t (:weight bold :slant italic))))

  (customize-set-face 'transient-key
    `((t (:weight bold :slant italic))))

  (customize-set-face 'vertico-group-title
    `((t (:weight bold :slant italic))))

  ;; doric-themes-italic-faces
  (customize-set-face 'aw-minibuffer-leading-char-face
    `((t (:slant italic))))

  (customize-set-face 'company-tooltip-annotation
    `((t (:slant italic))))

  (customize-set-face 'company-tooltip-annotation-selection
    `((t (:slant italic))))

  (customize-set-face 'completions-annotations
    `((t (:slant italic))))

  (customize-set-face 'corfu-annotations
    `((t (:slant italic))))

  (customize-set-face 'custom-comment
    `((t (:slant italic))))

  (customize-set-face 'custom-comment-tag
    `((t (:slant italic))))

  (customize-set-face 'custom-modified
    `((t (:slant italic))))

  (customize-set-face 'custom-rogue
    `((t (:slant italic))))

  (customize-set-face 'custom-saved
    `((t (:slant italic))))

  (customize-set-face 'custom-set
    `((t (:slant italic))))

  (customize-set-face 'custom-state
    `((t (:slant italic))))

  (customize-set-face 'custom-themed
    `((t (:slant italic))))

  (customize-set-face 'diary-anniversary
    `((t (:slant italic))))

  (customize-set-face 'diary-time
    `((t (:slant italic))))

  (customize-set-face 'diff-function
    `((t (:slant italic))))

  (customize-set-face 'diff-index
    `((t (:slant italic))))

  (customize-set-face 'elfeed-search-tag-face
    `((t (:slant italic))))

  (customize-set-face 'epa-string
    `((t (:slant italic))))

  (customize-set-face 'font-latex-doctex-documentation-face
    `((t (:slant italic))))

  (customize-set-face 'font-latex-doctex-preprocessor-face
    `((t (:slant italic))))

  (customize-set-face 'font-latex-italic-face
    `((t (:slant italic))))

  (customize-set-face 'font-lock-doc-face
    `((t (:slant italic))))

  (customize-set-face 'font-lock-doc-markup-face
    `((t (:slant italic))))

  (customize-set-face 'git-commit-comment-file
    `((t (:slant italic))))

  (customize-set-face 'git-commit-nonempty-second-line
    `((t (:slant italic))))

  (customize-set-face 'git-commit-overlong-summary
    `((t (:slant italic))))

  (customize-set-face 'gnus-cite-attribution
    `((t (:slant italic))))

  (customize-set-face 'gnus-emphasis-italic
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-mail-1-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-mail-2-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-mail-3-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-mail-low-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-news-1-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-news-2-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-news-3-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-news-4-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-news-5-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-news-6-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-group-news-low-empty
    `((t (:slant italic))))

  (customize-set-face 'gnus-server-offline
    `((t (:slant italic))))

  (customize-set-face 'help-argument-name
    `((t (:slant italic))))

  (customize-set-face 'holiday
    `((t (:slant italic))))

  (customize-set-face 'line-number-minor-tick
    `((t (:slant italic))))

  (customize-set-face 'magit-cherry-unmatched
    `((t (:slant italic))))

  (customize-set-face 'magit-mode-line-process-error
    `((t (:slant italic))))

  (customize-set-face 'magit-signature-error
    `((t (:slant italic))))

  (customize-set-face 'magit-signature-expired
    `((t (:slant italic))))

  (customize-set-face 'magit-signature-expired-key
    `((t (:slant italic))))

  (customize-set-face 'magit-signature-revoked
    `((t (:slant italic))))

  (customize-set-face 'magit-signature-untrusted
    `((t (:slant italic))))

  (customize-set-face 'markdown-blockquote-face
    `((t (:slant italic))))

  (customize-set-face 'markdown-inline-code-face
    `((t (:slant italic))))

  (customize-set-face 'notmuch-wash-cited-text
    `((t (:slant italic))))

  (customize-set-face 'org-agenda-structure-secondary
    `((t (:slant italic))))

  (customize-set-face 'org-inline-src-block
    `((t (:slant italic))))

  (customize-set-face 'org-latex-and-related
    `((t (:slant italic))))

  (customize-set-face 'org-priority
    `((t (:slant italic))))

  (customize-set-face 'package-description
    `((t (:slant italic))))

  (customize-set-face 'rcirc-dim-nick
    `((t (:slant italic))))

  (customize-set-face 'sh-heredoc
    `((t (:slant italic))))

  (customize-set-face 'shr-code
    `((t (:slant italic))))

  (customize-set-face 'speedbar-tag-face
    `((t (:slant italic))))

  (customize-set-face 'tab-line-tab-special
    `((t (:slant italic))))

  (customize-set-face 'transient-key-noop
    `((t (:slant italic))))

  (customize-set-face 'vc-dir-status-edited
    `((t (:slant italic))))

  (customize-set-face 'vc-git-log-edit-summary-max-warning
    `((t (:slant italic))))

  (customize-set-face 'vc-git-log-edit-summary-target-warning
    `((t (:slant italic))))

  (customize-set-face 'which-key-docstring-face
    `((t (:slant italic))))

  (customize-set-face 'which-key-group-description-face
    `((t (:slant italic))))

  (customize-set-face 'which-key-local-map-description-face
    `((t (:slant italic))))

  (customize-set-face 'woman-italic
    `((t (:slant italic))))

  (customize-set-face 'ztreep-node-count-children-face
    `((t (:slant italic))))

  ;; doric-themes-italic-only-faces
  (customize-set-face 'elisp-defvar
    `((t (:slant italic))))

  (customize-set-face 'elisp-shadowed-variable
    `((t (:slant italic))))

  (customize-set-face 'font-lock-variable-name-face
    `((t (:slant italic))))

  (customize-set-face 'font-lock-variable-use-face
    `((t (:slant italic))))

  (customize-set-face 'org-agenda-calendar-event
    `((t (:slant italic))))

  (customize-set-face 'org-agenda-calendar-sexp
    `((t (:slant italic))))

  (customize-set-face 'org-agenda-diary
    `((t (:slant italic))))

  ;; doric-themes-underline-emphasis-faces
  (customize-set-face 'Man-underline
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'company-preview-common
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'company-preview-search
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'company-tooltip-common
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'company-tooltip-common-selection
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'completions-common-part
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'completions-first-difference
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'consult-preview-match
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'custom-visibility
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'erc-underline-face
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'font-latex-underline-face
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'gnus-emphasis-highlight-words
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'lazy-highlight
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'notmuch-tag-added
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'orderless-match-face-0
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'orderless-match-face-1
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'orderless-match-face-2
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'orderless-match-face-3
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'proced-session-leader-pid
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'query-replace-preview
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'query-replace-preview-match
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'rcirc-my-nick
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'rcirc-nick-in-message
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'rcirc-nick-in-message-full-line
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'rcirc-track-nick
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'show-paren-mismatch
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'speedbar-selected-face
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'transient-mismatched-key
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'transient-nonstandard-key
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'which-key-special-key-face
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  ;; doric-themes-underline-emphasis-subtle-faces
  (customize-set-face 'elisp-variable-at-point
    `((t (:underline t :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'nobreak-space
    `((t (:underline t :foreground ,my-fg-shadow-subtle))))

  ;; doric-themes-underline-link-faces
  (customize-set-face 'button
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'custom-link
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'denote-faces-link
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'denote-faces-query-link
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'dictionary-reference-face
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'erc-button
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'info-node
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'info-xref
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'link
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'marginalia-file-priv-link
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-cite
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-cite-key
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-footnote
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-link
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'package-name
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'rcirc-url
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  (customize-set-face 'shr-link
    `((t (:underline t :foreground ,my-fg-accent-primary))))

  ;; doric-themes-underline-subtle-shadow-faces
  (customize-set-face 'diredfl-symlink
    `((t (:underline t :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'eshell-ls-symlink
    `((t (:underline t :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'info-xref-visited
    `((t (:underline t :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'link-visited
    `((t (:underline t :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-agenda-structure-filter
    `((t (:underline t :foreground ,my-fg-shadow-subtle))))

  ;; doric-themes-diff-added-faces
  (customize-set-face 'diff-added
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'diff-indicator-added
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'magit-diff-added
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'magit-diffstat-added
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'smerge-lower
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'transient-enabled-suffix
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'ztreep-diff-model-add-face
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  ;; doric-themes-diff-added-highlight-faces
  (customize-set-face 'diff-hl-dired-insert
    `((t (:foreground ,my-fg-green :background ,my-bg-green :weight bold))))

  (customize-set-face 'ediff-current-diff-B
    `((t (:foreground ,my-fg-green :background ,my-bg-green :weight bold))))

  (customize-set-face 'git-gutter:added
    `((t (:foreground ,my-fg-green :background ,my-bg-green :weight bold))))

  (customize-set-face 'magit-diff-added-highlight
    `((t (:foreground ,my-fg-green :background ,my-bg-green :weight bold))))

  ;; doric-themes-diff-added-refine-faces
  (customize-set-face 'ediff-fine-diff-B
    `((t (:background ,my-bg-green))))

  (customize-set-face 'magit-diff-added-indicator
    `((t (:background ,my-bg-green))))

  (customize-set-face 'smerge-refined-added
    `((t (:background ,my-bg-green))))

  ;; doric-themes-diff-changed-faces
  (customize-set-face 'diff-changed-unspecified
    `((t (:foreground ,my-fg-yellow :background ,my-bg-yellow))))

  (customize-set-face 'diff-indicator-changed
    `((t (:foreground ,my-fg-yellow :background ,my-bg-yellow))))

  (customize-set-face 'magit-diff-base
    `((t (:foreground ,my-fg-yellow :background ,my-bg-yellow))))

  (customize-set-face 'smerge-base
    `((t (:foreground ,my-fg-yellow :background ,my-bg-yellow))))

  (customize-set-face 'transient-value
    `((t (:foreground ,my-fg-yellow :background ,my-bg-yellow))))

  ;; doric-themes-diff-changed-highlight-faces
  (customize-set-face 'diff-hl-dired-change
    `((t (:foreground ,my-fg-yellow :background ,my-bg-yellow :weight bold))))

  (customize-set-face 'ediff-current-diff-C
    `((t (:foreground ,my-fg-yellow :background ,my-bg-yellow :weight bold))))

  (customize-set-face 'git-gutter:modified
    `((t (:foreground ,my-fg-yellow :background ,my-bg-yellow :weight bold))))

  (customize-set-face 'magit-diff-base-highlight
    `((t (:foreground ,my-fg-yellow :background ,my-bg-yellow :weight bold))))

  ;; doric-themes-diff-changed-refine-faces
  (customize-set-face 'ediff-fine-diff-C
    `((t (:background ,my-bg-yellow))))

  (customize-set-face 'magit-diff-base-indicator
    `((t (:background ,my-bg-yellow))))

  (customize-set-face 'smerge-refined-changed
    `((t (:background ,my-bg-yellow))))

  (customize-set-face 'transient-argument
    `((t (:background ,my-bg-yellow))))

  ;; doric-themes-diff-removed-faces
  (customize-set-face 'diff-indicator-removed
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'diff-removed
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'magit-diff-removed
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'magit-diffstat-removed
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'smerge-upper
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'transient-disabled-suffix
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'ztreep-diff-model-diff-face
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  ;; doric-themes-diff-removed-highlight-faces
  (customize-set-face 'diff-hl-dired-delete
    `((t (:foreground ,my-fg-red :background ,my-bg-red :weight bold))))

  (customize-set-face 'ediff-current-diff-A
    `((t (:foreground ,my-fg-red :background ,my-bg-red :weight bold))))

  (customize-set-face 'git-gutter:deleted
    `((t (:foreground ,my-fg-red :background ,my-bg-red :weight bold))))

  (customize-set-face 'magit-diff-removed-highlight
    `((t (:foreground ,my-fg-red :background ,my-bg-red :weight bold))))

  ;; doric-themes-diff-removed-refine-faces
  (customize-set-face 'ediff-fine-diff-A
    `((t (:background ,my-bg-red))))

  (customize-set-face 'magit-diff-removed-indicator
    `((t (:background ,my-bg-red))))

  (customize-set-face 'smerge-refined-removed
    `((t (:background ,my-bg-red))))

  ;; doric-themes-error-background-faces
  (customize-set-face 'flymake-error-fringe
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'magit-diff-whitespace-warning
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'trailing-whitespace
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'whitespace-trailing
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  ;; doric-themes-warning-background-faces
  (customize-set-face 'flymake-warning-fringe
    `((t (:foreground ,my-fg-yellow :background ,my-bg-yellow))))

  ;; doric-themes-success-background-faces
  (customize-set-face 'flymake-note-fringe
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  ;; doric-themes-error-foreground-only-faces
  (customize-set-face 'dired-broken-symlink
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'erc-dangerous-host-face
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'erc-error-face
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'error
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'ert-test-result-unexpected
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'flymake-error-echo
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'org-checkbox-statistics-todo
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'org-headline-todo
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'org-todo
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'whitespace-line
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'whitespace-space-after-tab
    `((t (:foreground ,my-fg-red))))

  (customize-set-face 'whitespace-space-before-tab
    `((t (:foreground ,my-fg-red))))

  ;; doric-themes-warning-foreground-only-faces
  (customize-set-face 'elisp-non-local-exit
    `((t (:foreground ,my-fg-yellow))))

  (customize-set-face 'elisp-warning-type
    `((t (:foreground ,my-fg-yellow))))

  (customize-set-face 'emacs-news-does-not-need-documentation
    `((t (:foreground ,my-fg-yellow))))

  (customize-set-face 'erc-nick-msg-face
    `((t (:foreground ,my-fg-yellow))))

  (customize-set-face 'erc-nick-prefix-face
    `((t (:foreground ,my-fg-yellow))))

  (customize-set-face 'flymake-warning-echo
    `((t (:foreground ,my-fg-yellow))))

  (customize-set-face 'font-latex-warning-face
    `((t (:foreground ,my-fg-yellow))))

  (customize-set-face 'font-lock-escape-facex
    `((t (:foreground ,my-fg-yellow))))

  (customize-set-face 'font-lock-warning-face
    `((t (:foreground ,my-fg-yellow))))

  (customize-set-face 'notmuch-tag-flagged
    `((t (:foreground ,my-fg-yellow))))

  (customize-set-face 'warning
    `((t (:foreground ,my-fg-yellow))))

  ;; doric-themes-success-foreground-only-faces
  (customize-set-face 'TeX-error-description-tex-said
    `((t (:foreground ,my-fg-green))))

  (customize-set-face 'emacs-news-is-documented
    `((t (:foreground ,my-fg-green))))

  (customize-set-face 'erc-keep-place-indicator-arrow
    `((t (:foreground ,my-fg-green))))

  (customize-set-face 'ert-test-result-expected
    `((t (:foreground ,my-fg-green))))

  (customize-set-face 'flymake-note-echo
    `((t (:foreground ,my-fg-green))))

  (customize-set-face 'org-agenda-done
    `((t (:foreground ,my-fg-green))))

  (customize-set-face 'org-checkbox-statistics-done
    `((t (:foreground ,my-fg-green))))

  (customize-set-face 'org-done
    `((t (:foreground ,my-fg-green))))

  (customize-set-face 'org-headline-done
    `((t (:foreground ,my-fg-green))))

  (customize-set-face 'success
    `((t (:foreground ,my-fg-green))))

  ;; doric-themes-error-underline-faces
  (customize-set-face 'flymake-error
    `((t (:underline t :foreground ,my-fg-red))))

  (customize-set-face 'flyspell-incorrect
    `((t (:underline t :foreground ,my-fg-red))))

  (customize-set-face 'notmuch-tag-deleted
    `((t (:underline t :foreground ,my-fg-red))))

  (customize-set-face 'writegood-duplicates-face
    `((t (:underline t :foreground ,my-fg-red))))

  ;; doric-themes-warning-underline-faces
  (customize-set-face 'flymake-warning
    `((t (:underline t :foreground ,my-fg-yellow))))

  (customize-set-face 'flyspell-duplicate
    `((t (:underline t :foreground ,my-fg-yellow))))

  (customize-set-face 'jinx-misspelled
    `((t (:underline t :foreground ,my-fg-yellow))))

  (customize-set-face 'writegood-passive-voice-face
    `((t (:underline t :foreground ,my-fg-yellow))))

  (customize-set-face 'writegood-weasels-face
    `((t (:underline t :foreground ,my-fg-yellow))))

  ;; doric-themes-success-underline-faces
  (customize-set-face 'flymake-note
    `((t (:underline t :foreground ,my-fg-green))))

  ;; doric-themes-cite-odd-faces
  (customize-set-face 'gnus-cite-11
    `((t (:foreground ,my-fg-blue))))

  (customize-set-face 'gnus-cite-3
    `((t (:foreground ,my-fg-blue))))

  (customize-set-face 'gnus-cite-5
    `((t (:foreground ,my-fg-blue))))

  (customize-set-face 'gnus-cite-7
    `((t (:foreground ,my-fg-blue))))

  (customize-set-face 'gnus-cite-9
    `((t (:foreground ,my-fg-blue))))

  (customize-set-face 'message-cited-text-1
    `((t (:foreground ,my-fg-blue))))

  (customize-set-face 'message-cited-text-3
    `((t (:foreground ,my-fg-blue))))

  (customize-set-face 'mu4e-cited-1-face
    `((t (:foreground ,my-fg-blue))))

  (customize-set-face 'mu4e-cited-3-face
    `((t (:foreground ,my-fg-blue))))

  (customize-set-face 'mu4e-cited-5-face
    `((t (:foreground ,my-fg-blue))))

  (customize-set-face 'mu4e-cited-7-face
    `((t (:foreground ,my-fg-blue))))

  ;; doric-themes-cite-even-faces
  (customize-set-face 'gnus-cite-10
    `((t (:foreground ,my-fg-cyan))))

  (customize-set-face 'gnus-cite-4
    `((t (:foreground ,my-fg-cyan))))

  (customize-set-face 'gnus-cite-6
    `((t (:foreground ,my-fg-cyan))))

  (customize-set-face 'gnus-cite-8
    `((t (:foreground ,my-fg-cyan))))

  (customize-set-face 'message-cited-text-2
    `((t (:foreground ,my-fg-cyan))))

  (customize-set-face 'message-cited-text-4
    `((t (:foreground ,my-fg-cyan))))

  (customize-set-face 'mu4e-cited-2-face
    `((t (:foreground ,my-fg-cyan))))

  (customize-set-face 'mu4e-cited-4-face
    `((t (:foreground ,my-fg-cyan))))

  (customize-set-face 'mu4e-cited-6-face
    `((t (:foreground ,my-fg-cyan))))

  ;; doric-themes-mark-select-faces
  (customize-set-face 'diredfl-flag-mark
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'diredfl-flag-mark-line
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'ibuffer-marked
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'log-view-marked
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'package-mark-install-line
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  (customize-set-face 'trashed-marked
    `((t (:foreground ,my-fg-green :background ,my-bg-green))))

  ;; doric-themes-mark-delete-faces
  (customize-set-face 'diredfl-deletion
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'diredfl-deletion-file-name
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'ibuffer-deletion
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'package-mark-delete-line
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  (customize-set-face 'trashed-deleted
    `((t (:foreground ,my-fg-red :background ,my-bg-red))))

  ;; explicit-other
  (customize-set-face 'ansi-color-black
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-blue
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-bright-black
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-bright-blue
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-bright-cyan
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-bright-green
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-bright-magenta
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-bright-red
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-bright-white
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-bright-yellow
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-cyan
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-green
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-magenta
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-red
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-white
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ansi-color-yellow
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'aw-leading-char-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'calendar-today
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'company-tooltip
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'completion-preview
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'completion-preview-common
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'completion-preview-exact
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'corfu-default
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'cursor
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'custom-button
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'custom-button-mouse
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'custom-button-pressed
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'custom-button-pressed-unraised
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'default
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'diff-hunk-header
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'erc-notice-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'fill-column-indicator
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'flymake-eol-information-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'flymake-error-echo-at-eol
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'flymake-note-echo-at-eol
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'flymake-warning-echo-at-eol
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'font-lock-comment-delimiter-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'font-lock-comment-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'fringe
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'help-key-binding
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'hi-black-hb
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'internal-border
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'isearch
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'isearch-fail
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'isearch-group-1
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'isearch-group-2
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'keycast-key
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-blue
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-blue-override-fg
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-cyan
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-cyan-override-fg
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-green
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-green-override-fg
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-magenta
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-magenta-override-fg
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-orange
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-orange-override-fg
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-purple
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-purple-override-fg
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-red
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-red-override-fg
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-slate
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-slate-override-fg
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-yellow
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'lin-yellow-override-fg
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-diff-context-highlight
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-diff-file-heading-highlight
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-diff-hunk-heading
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-diff-hunk-heading-highlight
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-diff-hunk-heading-selection
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-diff-lines-heading
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-section-heading-selection
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'magit-section-highlight
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'markdown-code-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'markdown-language-keyword-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'markdown-table-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'minibuffer-nonselected
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'mode-line
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'mode-line-active
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'mode-line-inactive
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'notmuch-message-summary-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-agenda-date-today
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-agenda-date-weekend
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-agenda-date-weekend-today
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-block
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-block-begin-line
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-block-end-line
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-code
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-column-title
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-date-selected
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-dispatcher-highlight
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-document-info-keyword
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-drawer
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-ellipsis
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-habit-alert-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-habit-alert-future-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-habit-clear-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-habit-clear-future-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-habit-overdue-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-habit-overdue-future-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-habit-ready-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-habit-ready-future-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-hide
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-indent
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-list-dt
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-meta-line
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-property-value
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-table
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'org-verbatim
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'pulsar-blue
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'pulsar-cyan
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'pulsar-green
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'pulsar-magenta
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'pulsar-red
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'pulsar-yellow
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'query-replace
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'read-multiple-choice-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'reb-match-0
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'reb-match-1
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'reb-match-2
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'reb-match-3
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ruler-mode-column-number
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ruler-mode-comment-column
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ruler-mode-current-column
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ruler-mode-default
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ruler-mode-fill-column
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ruler-mode-fringes
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ruler-mode-goal-column
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ruler-mode-margins
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ruler-mode-pad
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'ruler-mode-tab-stop
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'scroll-bar
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'separator-line
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'show-paren-match
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'spacious-padding-line-active
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'spacious-padding-line-inactive
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'spacious-padding-subtle-mode-line-active
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'spacious-padding-subtle-mode-line-inactive
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tab-bar-tab
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tab-bar-tab-inactive
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tab-line-tab
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tab-line-tab-current
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tab-line-tab-inactive
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tab-line-tab-inactive-alternate
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tmr-mode-line-active
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tmr-mode-line-soon
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tmr-mode-line-urgent
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tmr-tabulated-end-time
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tmr-tabulated-remaining-time
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tmr-tabulated-start-time
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tooltip
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'transient-key-exit
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'transient-key-recurse
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'transient-key-return
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'transient-key-stack
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'transient-key-stay
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'trashed-restored
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tty-menu-disabled-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tty-menu-enabled-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'tty-menu-selected-face
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'vc-edited-state
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'vc-locally-added-state
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'vertical-border
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'whitespace-big-indent
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'whitespace-empty
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'whitespace-hspace
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'whitespace-indentation
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'whitespace-missing-newline-at-eof
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'whitespace-newline
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'whitespace-space
    `((t (:foreground ,my-fg-main))))

  (customize-set-face 'whitespace-tab
    `((t (:foreground ,my-fg-main))))

  (message "Applied color theme template"))

;; Call to apply
;; (my-theme-apply)

(provide 'color-theme-template)
;;; color-theme-template.el ends here