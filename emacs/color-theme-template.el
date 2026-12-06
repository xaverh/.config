;;; color-theme-template.el --- Template using customize-set-face for all doric-themes faces
;;;
;;; Color constants defined at the top. Edit the hex values, then the faces will use them.
;;; Generated from https://github.com/protesilaos/doric-themes
;;; Inheritance information is preserved from the original Doric face mappings.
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

;; --- Apply faces (inheritance preserved) ---

(defun my-theme-apply ()
  "Apply all faces using the color constants above.
Inheritance is kept intact from the original Doric theme definitions."
  (interactive)

  ;; Core faces
  (customize-set-face 'default
    `((t (:background ,my-bg-main :foreground ,my-fg-main))))

  (customize-set-face 'cursor
    `((t (:background ,my-cursor))))

  (customize-set-face 'fringe
    `((t (:background unspecified :foreground ,my-fg-accent-primary))))

  (customize-set-face 'bold
    `((t (:weight bold))))

  (customize-set-face 'italic
    `((t (:slant italic))))

  (customize-set-face 'bold-italic
    `((t (:weight bold :slant italic))))

  (customize-set-face 'underline
    `((t (:underline t))))

  (customize-set-face 'internal-border
    `((t (:foreground ,my-border))))

  (customize-set-face 'vertical-border
    `((t (:foreground ,my-border))))

  (customize-set-face 'separator-line
    `((t (:underline ,my-border))))

  (customize-set-face 'scroll-bar
    `((t (:background ,my-bg-main :foreground ,my-border))))

  (customize-set-face 'fill-column-indicator
    `((t (:foreground ,my-bg-shadow-intense))))

  (customize-set-face 'tooltip
    `((t (:background ,my-bg-accent-primary :foreground ,my-fg-accent-primary))))

  (customize-set-face 'show-paren-match
    `((t (:inherit bold :background ,my-bg-accent-secondary :foreground ,my-fg-accent-secondary))))

  ;; doric-themes-accent-foreground-only-faces
  ;; attributes: :foreground ,my-fg-accent-primary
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
  ;; attributes: :inherit 'bold :foreground ,my-fg-accent-primary
  (customize-set-face 'erc-command-indicator-face
    `((t (:inherit 'bold :foreground ,my-fg-accent-primary))))

  (customize-set-face 'magit-branch-local
    `((t (:inherit 'bold :foreground ,my-fg-accent-primary))))

  (customize-set-face 'magit-branch-remote
    `((t (:inherit 'bold :foreground ,my-fg-accent-primary))))

  (customize-set-face 'magit-branch-remote-head
    `((t (:inherit 'bold :foreground ,my-fg-accent-primary))))

  (customize-set-face 'magit-branch-upstream
    `((t (:inherit 'bold :foreground ,my-fg-accent-primary))))

  (customize-set-face 'magit-diff-file-heading
    `((t (:inherit 'bold :foreground ,my-fg-accent-primary))))

  (customize-set-face 'notmuch-tag-unread
    `((t (:inherit 'bold :foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-document-title
    `((t (:inherit 'bold :foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-imminent-deadline
    `((t (:inherit 'bold :foreground ,my-fg-accent-primary))))


  ;; doric-themes-bold-faces
  ;; attributes: :inherit 'bold :foreground ,my-fg-shadow-intense
  (customize-set-face 'Man-overstrike
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'bookmark-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'bookmark-menu-bookmark
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'breadcrumb-imenu-leaf-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'breadcrumb-project-leaf-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'buffer-menu-buffer
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'calendar-month-header
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'change-log-file
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'circe-prompt-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'comint-highlight-prompt
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'company-tooltip-quick-access
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'company-tooltip-quick-access-selection
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'compilation-info
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'compilation-mode-line-exit
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'compilation-mode-line-fail
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'compilation-mode-line-run
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'compilation-warning
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'consult-async-failed
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'consult-async-finished
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'consult-async-running
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'consult-async-split
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'css-property
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'custom-face-tag
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'custom-group-subtitle
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'custom-group-tag
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'custom-group-tag-1
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'custom-variable-button
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'custom-variable-obsolete
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'custom-variable-tag
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'denote-faces-keywords
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'denote-faces-signature
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'denote-faces-subdirectory
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'dictionary-button-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'diff-nonexistent
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'ediff-fine-diff-Ancestor
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'edmacro-label
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'elfeed-log-debug-level-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'elfeed-log-error-level-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'elfeed-log-info-level-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'elfeed-log-warn-level-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'elisp-macro
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'elisp-special-form
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'erc-bold-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'erc-nick-default-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'erc-pal-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'erc-prompt-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eshell-ls-archive
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eshell-ls-backup
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eshell-ls-clutter
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eshell-ls-directory
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eshell-ls-missing
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eshell-ls-product
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eshell-prompt
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-latex-bold-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-latex-sectioning-0-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-latex-sectioning-1-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-latex-sectioning-2-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-latex-sectioning-3-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-latex-sectioning-4-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-latex-sectioning-5-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-latex-slide-title-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-lock-keyword-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-lock-operator-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-lock-regexp-grouping-backslash
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'font-lock-regexp-grouping-construct
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'geiser-font-lock-repl-prompt
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-emphasis-bold
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-mail-1
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-mail-2
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-mail-3
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-mail-low
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-news-1
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-news-2
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-news-3
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-news-4
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-news-5
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-news-6
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-group-news-low
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-header-content
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-header-from
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-header-newsgroups
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-header-subject
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-server-cloud
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-summary-high-ticked
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-summary-low-ticked
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-summary-normal-ticked
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'grep-heading
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'help-for-help-header
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'ibuffer-filter-group-name
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'ibuffer-title
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'icomplete-first-match
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'indium-repl-prompt-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'info-header-node
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'info-index-match
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'info-menu-header
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'info-menu-star
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'info-title-1
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'info-title-2
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'info-title-3
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'info-title-4
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'keycast-command
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'log-edit-summary
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'magit-mode-line-process
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'magit-process-ok
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'magit-signature-good
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'magit-tag
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'message-header-subject
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'message-header-to
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'minibuffer-prompt
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'mode-line-buffer-id
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'mode-line-emphasis
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'org-agenda-structure
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'proced-emacs-pid
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'proced-sort-header
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'rcirc-other-nick
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'rcirc-prompt
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'reb-regexp-grouping-backslash
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'reb-regexp-grouping-construct
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'sh-escaped-newline
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'sh-quoted-exec
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'shortdoc-heading
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'shr-h1
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'shr-h2
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'shr-h3
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'shr-h4
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'shr-h5
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'shr-h6
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'slime-repl-prompt-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'sly-mrepl-prompt-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'so-long-mode-line-active
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'speedbar-button-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'telega-chat-prompt
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'texinfo-heading
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'trashed-directory
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'vc-conflict-state
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'vc-dir-header
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'vc-dir-key-binding-hint-label
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'vc-dir-status-warning
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'vc-locked-state
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'vc-missing-state
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'vc-needs-update-state
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'vc-removed-state
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'which-func
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'woman-bold
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'world-clock-label
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'xref-file-header
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'ztreep-diff-header-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'ztreep-header-face
    `((t (:inherit 'bold :foreground ,my-fg-shadow-intense))))


  ;; doric-themes-bold-intense-faces
  ;; attributes: :inherit 'bold :foreground ,my-fg-main
  (customize-set-face 'change-log-list
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'dired-header
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'diredfl-dir-heading
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'elfeed-search-unread-count-face
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'elfeed-search-unread-title-face
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'elisp-throw-tag
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'erc-action-face
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'git-commit-summary
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'gnus-header-name
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'line-number-current-line
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'log-edit-header
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'magit-branch-current
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'magit-section-heading
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'markdown-header-face-1
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'markdown-header-face-2
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'markdown-header-face-3
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'markdown-header-face-4
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'markdown-header-face-5
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'markdown-header-face-6
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'markdown-metadata-key-face
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'message-header-name
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'notmuch-crypto-decryption
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'notmuch-crypto-signature-bad
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'notmuch-crypto-signature-good
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'notmuch-crypto-signature-good-key
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'notmuch-crypto-signature-unknown
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-agenda-current-time
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-agenda-date
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-agenda-filter-category
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-agenda-filter-effort
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-agenda-filter-regexp
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-agenda-filter-tags
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-level-1
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-level-2
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-level-3
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-level-4
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-level-5
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-level-6
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-level-7
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-level-8
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-table-header
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-tag-group
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'org-target
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'outline-1
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'outline-2
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'outline-3
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'outline-4
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'outline-5
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'outline-6
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'outline-7
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'outline-8
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'package-help-section-name
    `((t (:inherit 'bold :foreground ,my-fg-main))))

  (customize-set-face 'transient-heading
    `((t (:inherit 'bold :foreground ,my-fg-main))))


  ;; doric-themes-bold-italic-faces
  ;; attributes: :inherit 'bold-italic :foreground ,my-fg-shadow-subtle
  (customize-set-face 'aw-key-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'change-log-conditionals
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'comint-highlight-input
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'compilation-error
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'completions-group-title
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'confusingly-reordered
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'consult-imenu-prefix
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'consult-key
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'css-proprietary-property
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'css-selector
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-changed
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-invalid
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'dictionary-word-entry-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diff-error
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diff-file-header
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'dired-warning
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elfeed-search-filter-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-ampersand
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-condition
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-defcharset
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-defcoding
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-defface
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-deficon
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-defoclosure
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-function-property-declaration
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-major-mode-name
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-nnoo-backend
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-rx
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-shorthand-font-lock-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-slot
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-symbol-role-definition
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'erc-current-nick-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'erc-my-nick-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'erc-my-nick-prefix-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'eww-invalid-certificate
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-lock-builtin-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-lock-preprocessor-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-lock-type-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'git-commit-comment-action
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'git-commit-comment-branch-local
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'git-commit-comment-branch-remote
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'git-commit-comment-heading
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-emphasis-bold-italic
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-server-denied
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ibuffer-locked-buffer
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ido-indicator
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'info-header-xref
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'line-number-major-tick
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-branch-warning
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-process-ng
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-signature-bad
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-file-priv-dir
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'marginalia-key
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'message-mml
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-agenda-dimmed-todo-face
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-macro
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-mode-line-clock-overrun
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'package-status-avail-obso
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'package-status-disabled
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'package-status-held
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'package-status-incompat
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'package-status-unsigned
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'proced-memory-high-usage
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'proced-run-status-code
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'proced-uninterruptible-sleep-status-code
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'rcirc-bright-nick
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'rcirc-track-keyword
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'smerge-markers
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'tab-line-tab-modified
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'transient-key
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'vertico-group-title
    `((t (:inherit 'bold-italic :foreground ,my-fg-shadow-subtle))))


  ;; doric-themes-cite-even-faces
  ;; attributes: :inherit 'italic :foreground ,my-fg-shadow-subtle
  (customize-set-face 'gnus-cite-10
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-cite-4
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-cite-6
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-cite-8
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'message-cited-text-2
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'message-cited-text-4
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'mu4e-cited-2-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'mu4e-cited-4-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'mu4e-cited-6-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))


  ;; doric-themes-cite-odd-faces
  ;; attributes: :inherit 'italic :foreground ,my-fg-accent-primary
  (customize-set-face 'gnus-cite-11
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))

  (customize-set-face 'gnus-cite-3
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))

  (customize-set-face 'gnus-cite-5
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))

  (customize-set-face 'gnus-cite-7
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))

  (customize-set-face 'gnus-cite-9
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))

  (customize-set-face 'message-cited-text-1
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))

  (customize-set-face 'message-cited-text-3
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))

  (customize-set-face 'mu4e-cited-1-face
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))

  (customize-set-face 'mu4e-cited-3-face
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))

  (customize-set-face 'mu4e-cited-5-face
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))

  (customize-set-face 'mu4e-cited-7-face
    `((t (:inherit 'italic :foreground ,my-fg-accent-primary))))


  ;; doric-themes-diff-added-faces
  ;; attributes: :background '(doric-themes-adjust-value ,my-bg-green -10
  (customize-set-face 'diff-added
    `((t (:background '(doric-themes-adjust-value ,my-bg-green -10))))

  (customize-set-face 'diff-indicator-added
    `((t (:background '(doric-themes-adjust-value ,my-bg-green -10))))

  (customize-set-face 'magit-diff-added
    `((t (:background '(doric-themes-adjust-value ,my-bg-green -10))))

  (customize-set-face 'magit-diffstat-added
    `((t (:background '(doric-themes-adjust-value ,my-bg-green -10))))

  (customize-set-face 'smerge-lower
    `((t (:background '(doric-themes-adjust-value ,my-bg-green -10))))

  (customize-set-face 'transient-enabled-suffix
    `((t (:background '(doric-themes-adjust-value ,my-bg-green -10))))

  (customize-set-face 'ztreep-diff-model-add-face
    `((t (:background '(doric-themes-adjust-value ,my-bg-green -10))))


  ;; doric-themes-diff-added-highlight-faces
  ;; attributes: :background ,my-bg-green :foreground ,my-fg-green
  (customize-set-face 'diff-hl-dired-insert
    `((t (:background ,my-bg-green :foreground ,my-fg-green))))

  (customize-set-face 'ediff-current-diff-B
    `((t (:background ,my-bg-green :foreground ,my-fg-green))))

  (customize-set-face 'git-gutter:added
    `((t (:background ,my-bg-green :foreground ,my-fg-green))))

  (customize-set-face 'magit-diff-added-highlight
    `((t (:background ,my-bg-green :foreground ,my-fg-green))))


  ;; doric-themes-diff-added-refine-faces
  ;; attributes: :inherit 'bold :background '(doric-themes-adjust-value ,my-bg-green 10
  (customize-set-face 'ediff-fine-diff-B
    `((t (:inherit 'bold :background '(doric-themes-adjust-value ,my-bg-green 10))))

  (customize-set-face 'magit-diff-added-indicator
    `((t (:inherit 'bold :background '(doric-themes-adjust-value ,my-bg-green 10))))

  (customize-set-face 'smerge-refined-added
    `((t (:inherit 'bold :background '(doric-themes-adjust-value ,my-bg-green 10))))


  ;; doric-themes-diff-changed-faces
  ;; attributes: :background '(doric-themes-adjust-value ,my-bg-yellow -10
  (customize-set-face 'diff-changed-unspecified
    `((t (:background '(doric-themes-adjust-value ,my-bg-yellow -10))))

  (customize-set-face 'diff-indicator-changed
    `((t (:background '(doric-themes-adjust-value ,my-bg-yellow -10))))

  (customize-set-face 'magit-diff-base
    `((t (:background '(doric-themes-adjust-value ,my-bg-yellow -10))))

  (customize-set-face 'smerge-base
    `((t (:background '(doric-themes-adjust-value ,my-bg-yellow -10))))

  (customize-set-face 'transient-value
    `((t (:background '(doric-themes-adjust-value ,my-bg-yellow -10))))


  ;; doric-themes-diff-changed-highlight-faces
  ;; attributes: :background ,my-bg-yellow :foreground ,my-fg-yellow
  (customize-set-face 'diff-hl-dired-change
    `((t (:background ,my-bg-yellow :foreground ,my-fg-yellow))))

  (customize-set-face 'ediff-current-diff-C
    `((t (:background ,my-bg-yellow :foreground ,my-fg-yellow))))

  (customize-set-face 'git-gutter:modified
    `((t (:background ,my-bg-yellow :foreground ,my-fg-yellow))))

  (customize-set-face 'magit-diff-base-highlight
    `((t (:background ,my-bg-yellow :foreground ,my-fg-yellow))))


  ;; doric-themes-diff-changed-refine-faces
  ;; attributes: :inherit 'bold :background '(doric-themes-adjust-value ,my-bg-yellow 10
  (customize-set-face 'ediff-fine-diff-C
    `((t (:inherit 'bold :background '(doric-themes-adjust-value ,my-bg-yellow 10))))

  (customize-set-face 'magit-diff-base-indicator
    `((t (:inherit 'bold :background '(doric-themes-adjust-value ,my-bg-yellow 10))))

  (customize-set-face 'smerge-refined-changed
    `((t (:inherit 'bold :background '(doric-themes-adjust-value ,my-bg-yellow 10))))

  (customize-set-face 'transient-argument
    `((t (:inherit 'bold :background '(doric-themes-adjust-value ,my-bg-yellow 10))))


  ;; doric-themes-diff-removed-faces
  ;; attributes: :background '(doric-themes-adjust-value ,my-bg-red -10
  (customize-set-face 'diff-indicator-removed
    `((t (:background '(doric-themes-adjust-value ,my-bg-red -10))))

  (customize-set-face 'diff-removed
    `((t (:background '(doric-themes-adjust-value ,my-bg-red -10))))

  (customize-set-face 'magit-diff-removed
    `((t (:background '(doric-themes-adjust-value ,my-bg-red -10))))

  (customize-set-face 'magit-diffstat-removed
    `((t (:background '(doric-themes-adjust-value ,my-bg-red -10))))

  (customize-set-face 'smerge-upper
    `((t (:background '(doric-themes-adjust-value ,my-bg-red -10))))

  (customize-set-face 'transient-disabled-suffix
    `((t (:background '(doric-themes-adjust-value ,my-bg-red -10))))

  (customize-set-face 'ztreep-diff-model-diff-face
    `((t (:background '(doric-themes-adjust-value ,my-bg-red -10))))


  ;; doric-themes-diff-removed-highlight-faces
  ;; attributes: :background ,my-bg-red :foreground ,my-fg-red
  (customize-set-face 'diff-hl-dired-delete
    `((t (:background ,my-bg-red :foreground ,my-fg-red))))

  (customize-set-face 'ediff-current-diff-A
    `((t (:background ,my-bg-red :foreground ,my-fg-red))))

  (customize-set-face 'git-gutter:deleted
    `((t (:background ,my-bg-red :foreground ,my-fg-red))))

  (customize-set-face 'magit-diff-removed-highlight
    `((t (:background ,my-bg-red :foreground ,my-fg-red))))


  ;; doric-themes-diff-removed-refine-faces
  ;; attributes: :inherit 'bold :background '(doric-themes-adjust-value ,my-bg-red 10
  (customize-set-face 'ediff-fine-diff-A
    `((t (:inherit 'bold :background '(doric-themes-adjust-value ,my-bg-red 10))))

  (customize-set-face 'magit-diff-removed-indicator
    `((t (:inherit 'bold :background '(doric-themes-adjust-value ,my-bg-red 10))))

  (customize-set-face 'smerge-refined-removed
    `((t (:inherit 'bold :background '(doric-themes-adjust-value ,my-bg-red 10))))


  ;; doric-themes-error-background-faces
  ;; attributes: :background ,my-bg-red
  (customize-set-face 'flymake-error-fringe
    `((t (:background ,my-bg-red))))

  (customize-set-face 'magit-diff-whitespace-warning
    `((t (:background ,my-bg-red))))

  (customize-set-face 'trailing-whitespace
    `((t (:background ,my-bg-red))))

  (customize-set-face 'whitespace-trailing
    `((t (:background ,my-bg-red))))


  ;; doric-themes-error-foreground-only-faces
  ;; attributes: :inherit 'bold :foreground ,my-fg-red
  (customize-set-face 'dired-broken-symlink
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'erc-dangerous-host-face
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'erc-error-face
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'error
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'ert-test-result-unexpected
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'flymake-error-echo
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'org-checkbox-statistics-todo
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'org-headline-todo
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'org-todo
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'whitespace-line
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'whitespace-space-after-tab
    `((t (:inherit 'bold :foreground ,my-fg-red))))

  (customize-set-face 'whitespace-space-before-tab
    `((t (:inherit 'bold :foreground ,my-fg-red))))


  ;; doric-themes-error-underline-faces
  ;; attributes: :underline '(list :style 'wave :color ,my-fg-red
  (customize-set-face 'flymake-error
    `((t (:underline '(list :style 'wave :color ,my-fg-red))))

  (customize-set-face 'flyspell-incorrect
    `((t (:underline '(list :style 'wave :color ,my-fg-red))))

  (customize-set-face 'notmuch-tag-deleted
    `((t (:underline '(list :style 'wave :color ,my-fg-red))))

  (customize-set-face 'writegood-duplicates-face
    `((t (:underline '(list :style 'wave :color ,my-fg-red))))


  ;; doric-themes-intense-shadow-faces
  ;; attributes: :background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense
  (customize-set-face 'avy-lead-face
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'avy-lead-face-0
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'avy-lead-face-1
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'avy-lead-face-2
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'blink-matching-paren-offscreen
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'company-template-field
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'company-tooltip-scrollbar-thumb
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'company-tooltip-selection
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'corfu-current
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eldoc-highlight-function-argument
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eww-form-file
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'eww-form-submit
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'geiser-font-lock-autodoc-current-arg
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'git-gutter:unchanged
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'gnus-summary-cancelled
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'lsp-signature-highlight-function-argument
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'magit-blame-highlight
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'magit-diff-lines-boundary
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'org-agenda-clocking
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'region
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'speedbar-separator-face
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))

  (customize-set-face 'substitute-match
    `((t (:background ,my-bg-shadow-intense :foreground ,my-fg-shadow-intense))))


  ;; doric-themes-intense-shadow-foreground-only-faces
  ;; attributes: :foreground ,my-fg-shadow-intense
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


  ;; doric-themes-italic-faces
  ;; attributes: :inherit 'italic :foreground ,my-fg-shadow-subtle
  (customize-set-face 'aw-minibuffer-leading-char-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'company-tooltip-annotation
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'company-tooltip-annotation-selection
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'completions-annotations
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'corfu-annotations
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-comment
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-comment-tag
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-modified
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-rogue
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-saved
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-set
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-state
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'custom-themed
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diary-anniversary
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diary-time
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diff-function
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'diff-index
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elfeed-search-tag-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'epa-string
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-latex-doctex-documentation-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-latex-doctex-preprocessor-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-latex-italic-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-lock-doc-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'font-lock-doc-markup-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'git-commit-comment-file
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'git-commit-nonempty-second-line
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'git-commit-overlong-summary
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-cite-attribution
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-emphasis-italic
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-mail-1-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-mail-2-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-mail-3-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-mail-low-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-news-1-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-news-2-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-news-3-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-news-4-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-news-5-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-news-6-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-group-news-low-empty
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'gnus-server-offline
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'help-argument-name
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'holiday
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'line-number-minor-tick
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-cherry-unmatched
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-mode-line-process-error
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-signature-error
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-signature-expired
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-signature-expired-key
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-signature-revoked
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-signature-untrusted
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'markdown-blockquote-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'markdown-inline-code-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'notmuch-wash-cited-text
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-agenda-structure-secondary
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-inline-src-block
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-latex-and-related
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-priority
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'package-description
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'rcirc-dim-nick
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'sh-heredoc
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'shr-code
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'speedbar-tag-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'tab-line-tab-special
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'transient-key-noop
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'vc-dir-status-edited
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'vc-git-log-edit-summary-max-warning
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'vc-git-log-edit-summary-target-warning
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'which-key-docstring-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'which-key-group-description-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'which-key-local-map-description-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'woman-italic
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ztreep-node-count-children-face
    `((t (:inherit 'italic :foreground ,my-fg-shadow-subtle))))


  ;; doric-themes-italic-only-faces
  ;; attributes: :inherit 'italic
  (customize-set-face 'elisp-defvar
    `((t (:inherit 'italic))))

  (customize-set-face 'elisp-shadowed-variable
    `((t (:inherit 'italic))))

  (customize-set-face 'font-lock-variable-name-face
    `((t (:inherit 'italic))))

  (customize-set-face 'font-lock-variable-use-face
    `((t (:inherit 'italic))))

  (customize-set-face 'org-agenda-calendar-event
    `((t (:inherit 'italic))))

  (customize-set-face 'org-agenda-calendar-sexp
    `((t (:inherit 'italic))))

  (customize-set-face 'org-agenda-diary
    `((t (:inherit 'italic))))


  ;; doric-themes-main-foreground-only-faces
  ;; attributes: :foreground ,my-fg-main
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


  ;; doric-themes-mark-delete-faces
  ;; attributes: :inherit 'bold-italic :background ,my-bg-red :foreground ,my-fg-red
  (customize-set-face 'diredfl-deletion
    `((t (:inherit 'bold-italic :background ,my-bg-red :foreground ,my-fg-red))))

  (customize-set-face 'diredfl-deletion-file-name
    `((t (:inherit 'bold-italic :background ,my-bg-red :foreground ,my-fg-red))))

  (customize-set-face 'ibuffer-deletion
    `((t (:inherit 'bold-italic :background ,my-bg-red :foreground ,my-fg-red))))

  (customize-set-face 'package-mark-delete-line
    `((t (:inherit 'bold-italic :background ,my-bg-red :foreground ,my-fg-red))))

  (customize-set-face 'trashed-deleted
    `((t (:inherit 'bold-italic :background ,my-bg-red :foreground ,my-fg-red))))


  ;; doric-themes-mark-select-faces
  ;; attributes: :inherit 'bold-italic :background ,my-bg-green :foreground ,my-fg-green
  (customize-set-face 'diredfl-flag-mark
    `((t (:inherit 'bold-italic :background ,my-bg-green :foreground ,my-fg-green))))

  (customize-set-face 'diredfl-flag-mark-line
    `((t (:inherit 'bold-italic :background ,my-bg-green :foreground ,my-fg-green))))

  (customize-set-face 'ibuffer-marked
    `((t (:inherit 'bold-italic :background ,my-bg-green :foreground ,my-fg-green))))

  (customize-set-face 'log-view-marked
    `((t (:inherit 'bold-italic :background ,my-bg-green :foreground ,my-fg-green))))

  (customize-set-face 'package-mark-install-line
    `((t (:inherit 'bold-italic :background ,my-bg-green :foreground ,my-fg-green))))

  (customize-set-face 'trashed-marked
    `((t (:inherit 'bold-italic :background ,my-bg-green :foreground ,my-fg-green))))


  ;; doric-themes-selection-faces
  ;; attributes: :background ,my-bg-accent-primary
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


  ;; doric-themes-subtle-shadow-faces
  ;; attributes: :background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle
  (customize-set-face 'company-tooltip-scrollbar-track
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'consult-preview-line
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'corfu-popupinfo
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'edebug-enabled-breakpoint
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ediff-even-diff-A
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ediff-even-diff-Ancestor
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ediff-even-diff-B
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ediff-even-diff-C
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ediff-odd-diff-A
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ediff-odd-diff-Ancestor
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ediff-odd-diff-B
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'ediff-odd-diff-C
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'elisp-unknown-call
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'eww-form-checkbox
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'eww-form-select
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'eww-form-text
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'eww-form-textarea
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'git-gutter:separator
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'header-line
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'header-line-inactive
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-blame-heading
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'magit-blame-margin
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'match
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'menu
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'message-separator
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'mu4e-region-code
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-agenda-restriction-lock
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-clock-overlay
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'secondary-selection
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'show-paren-match-expression
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'shr-mark
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'tab-bar
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'tab-line
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'tool-bar
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'vc-dir-status-ignored
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'widget-documentation
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'widget-field
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'widget-inactive
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'widget-single-line-field
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'widget-unselected
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'xref-match
    `((t (:background ,my-bg-shadow-subtle :foreground ,my-fg-shadow-subtle))))


  ;; doric-themes-subtle-shadow-foreground-only-faces
  ;; attributes: :foreground ,my-fg-shadow-subtle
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


  ;; doric-themes-success-background-faces
  ;; attributes: :background ,my-bg-green
  (customize-set-face 'flymake-note-fringe
    `((t (:background ,my-bg-green))))


  ;; doric-themes-success-foreground-only-faces
  ;; attributes: :inherit 'bold :foreground ,my-fg-green
  (customize-set-face 'TeX-error-description-tex-said
    `((t (:inherit 'bold :foreground ,my-fg-green))))

  (customize-set-face 'emacs-news-is-documented
    `((t (:inherit 'bold :foreground ,my-fg-green))))

  (customize-set-face 'erc-keep-place-indicator-arrow
    `((t (:inherit 'bold :foreground ,my-fg-green))))

  (customize-set-face 'ert-test-result-expected
    `((t (:inherit 'bold :foreground ,my-fg-green))))

  (customize-set-face 'flymake-note-echo
    `((t (:inherit 'bold :foreground ,my-fg-green))))

  (customize-set-face 'org-agenda-done
    `((t (:inherit 'bold :foreground ,my-fg-green))))

  (customize-set-face 'org-checkbox-statistics-done
    `((t (:inherit 'bold :foreground ,my-fg-green))))

  (customize-set-face 'org-done
    `((t (:inherit 'bold :foreground ,my-fg-green))))

  (customize-set-face 'org-headline-done
    `((t (:inherit 'bold :foreground ,my-fg-green))))

  (customize-set-face 'success
    `((t (:inherit 'bold :foreground ,my-fg-green))))


  ;; doric-themes-success-underline-faces
  ;; attributes: :underline '(list :style 'wave :color ,my-fg-cyan
  (customize-set-face 'flymake-note
    `((t (:underline '(list :style 'wave :color ,my-fg-cyan))))


  ;; doric-themes-underline-emphasis-faces
  ;; attributes: :inherit ''(underline italic
  (customize-set-face 'Man-underline
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'company-preview-common
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'company-preview-search
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'company-tooltip-common
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'company-tooltip-common-selection
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'completions-common-part
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'completions-first-difference
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'consult-preview-match
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'custom-visibility
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'erc-underline-face
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'font-latex-underline-face
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'gnus-emphasis-highlight-words
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'lazy-highlight
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'notmuch-tag-added
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'orderless-match-face-0
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'orderless-match-face-1
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'orderless-match-face-2
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'orderless-match-face-3
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'proced-session-leader-pid
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'query-replace-preview
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'query-replace-preview-match
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'rcirc-my-nick
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'rcirc-nick-in-message
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'rcirc-nick-in-message-full-line
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'rcirc-track-nick
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'show-paren-mismatch
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'speedbar-selected-face
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'transient-mismatched-key
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'transient-nonstandard-key
    `((t (:inherit ''(underline italic))))

  (customize-set-face 'which-key-special-key-face
    `((t (:inherit ''(underline italic))))


  ;; doric-themes-underline-emphasis-subtle-faces
  ;; attributes: :underline ,my-border
  (customize-set-face 'elisp-variable-at-point
    `((t (:underline ,my-border))))

  (customize-set-face 'nobreak-space
    `((t (:underline ,my-border))))


  ;; doric-themes-underline-link-faces
  ;; attributes: :inherit 'underline :foreground ,my-fg-accent-primary
  (customize-set-face 'button
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'custom-link
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'denote-faces-link
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'denote-faces-query-link
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'dictionary-reference-face
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'erc-button
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'info-node
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'info-xref
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'link
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'marginalia-file-priv-link
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-cite
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-cite-key
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-footnote
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'org-link
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'package-name
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'rcirc-url
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))

  (customize-set-face 'shr-link
    `((t (:inherit 'underline :foreground ,my-fg-accent-primary))))


  ;; doric-themes-underline-subtle-shadow-faces
  ;; attributes: :inherit 'underline :foreground ,my-fg-shadow-subtle
  (customize-set-face 'diredfl-symlink
    `((t (:inherit 'underline :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'eshell-ls-symlink
    `((t (:inherit 'underline :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'info-xref-visited
    `((t (:inherit 'underline :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'link-visited
    `((t (:inherit 'underline :foreground ,my-fg-shadow-subtle))))

  (customize-set-face 'org-agenda-structure-filter
    `((t (:inherit 'underline :foreground ,my-fg-shadow-subtle))))


  ;; doric-themes-warning-background-faces
  ;; attributes: :background ,my-bg-yellow
  (customize-set-face 'flymake-warning-fringe
    `((t (:background ,my-bg-yellow))))


  ;; doric-themes-warning-foreground-only-faces
  ;; attributes: :inherit 'bold :foreground ,my-fg-yellow
  (customize-set-face 'elisp-non-local-exit
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))

  (customize-set-face 'elisp-warning-type
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))

  (customize-set-face 'emacs-news-does-not-need-documentation
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))

  (customize-set-face 'erc-nick-msg-face
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))

  (customize-set-face 'erc-nick-prefix-face
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))

  (customize-set-face 'flymake-warning-echo
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))

  (customize-set-face 'font-latex-warning-face
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))

  (customize-set-face 'font-lock-escape-facex
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))

  (customize-set-face 'font-lock-warning-face
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))

  (customize-set-face 'notmuch-tag-flagged
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))

  (customize-set-face 'warning
    `((t (:inherit 'bold :foreground ,my-fg-yellow))))


  ;; doric-themes-warning-underline-faces
  ;; attributes: :underline '(list :style 'wave :color ,my-fg-yellow
  (customize-set-face 'flymake-warning
    `((t (:underline '(list :style 'wave :color ,my-fg-yellow))))

  (customize-set-face 'flyspell-duplicate
    `((t (:underline '(list :style 'wave :color ,my-fg-yellow))))

  (customize-set-face 'jinx-misspelled
    `((t (:underline '(list :style 'wave :color ,my-fg-yellow))))

  (customize-set-face 'writegood-passive-voice-face
    `((t (:underline '(list :style 'wave :color ,my-fg-yellow))))

  (customize-set-face 'writegood-weasels-face
    `((t (:underline '(list :style 'wave :color ,my-fg-yellow))))


  (message "Applied color theme template"))

;; (my-theme-apply)

(provide 'color-theme-template)
;;; color-theme-template.el ends here