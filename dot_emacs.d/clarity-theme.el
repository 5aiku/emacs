;; -*- lexical-binding: t; -*-

(deftheme clarity "A minimalist, high-contrast theme focused on structure and clarity without bold fonts.")

(let ((white         "#ffffff")
      (walnut        "#ebc794")
      (dark-gray     "#131313")
      (hl-line-bg    "#262626")
      (region-bg     "#2a3b5d")
      (light-green   "#73df73")
      (cyan          "#72a4bc")
      (blood         "#570007")
      (light-red     "#e15c4d")
      (gold          "#f0bc00")
      (eucalyptus    "#fac03b")
      (muted-gray    "#566981")
      (bg-alt        "#161c23")
      (pale-purple   "#a48fac")
      (ui-bg         "#1f252c"))

  (custom-theme-set-faces
   'clarity

   ;; Basic UI Elements
   `(default ((t (:background ,dark-gray :foreground ,walnut))))
   `(cursor ((t (:background ,white))))
   `(region ((t (:background ,region-bg :foreground ,white))))
   `(hl-line ((t (:background ,hl-line-bg))))

   ;; UI Boundaries
   `(line-number ((t (:foreground ,muted-gray :background ,dark-gray))))
   `(line-number-current-line ((t (:foreground ,cyan :background ,dark-gray :weight normal))))
   `(mode-line ((t (:background ,hl-line-bg :foreground ,white :box nil))))
   `(mode-line-inactive ((t (:background ,dark-gray :foreground ,muted-gray :box nil))))
   `(error ((t (:background ,blood :foreground ,white))))

   ;; Search & Match
   `(isearch ((t (:background ,eucalyptus :foreground ,dark-gray))))
   `(lazy-highlight ((t (:background ,region-bg :foreground ,white))))
   `(match ((t (:background ,region-bg :foreground ,cyan))))

   ;; Syntax Highlighting (Font-Lock)
   `(font-lock-comment-face ((t (:foreground ,cyan :slant normal))))
   `(font-lock-string-face ((t (:foreground ,eucalyptus))))
   `(font-lock-doc-face ((t (:foreground ,eucalyptus :slant normal))))
   `(font-lock-constant-face ((t (:foreground ,eucalyptus))))
   `(font-lock-keyword-face ((t (:foreground ,white :slant normal :weight normal))))
   `(font-lock-builtin-face ((t (:foreground ,white))))
   `(font-lock-function-name-face ((t (:foreground ,walnut :slant normal :weight normal))))
   `(font-lock-variable-name-face ((t (:foreground ,walnut))))
   `(font-lock-type-face ((t (:foreground ,light-green))))
   `(font-lock-warning-face ((t (:foreground ,gold))))

   ;; Rust attributes & Preprocessor macros
   `(font-lock-preprocessor-face ((t (:foreground ,pale-purple))))
   `(treesit-font-lock-attribute-face ((t (:foreground ,pale-purple))))
   `(treesit-font-lock-macro-face ((t (:foreground ,cyan))))
   `(treesit-font-lock-property-face ((t (:foreground ,walnut))))

   ;; Diagnostic Highlights
   `(flymake-error ((t (:underline (:style wave :color ,light-red)))))
   `(flymake-warning ((t (:underline (:style wave :color ,gold)))))
   `(flymake-note ((t (:underline (:style wave :color ,cyan)))))
   `(flycheck-error ((t (:underline (:style wave :color ,light-red)))))
   `(flycheck-warning ((t (:underline (:style wave :color ,gold)))))
   `(flycheck-info ((t (:underline (:style wave :color ,cyan)))))

   ;; ==============================================================
   ;; Org Mode (Uniform sizes, explicit styles, clean code blocks)
   ;; ==============================================================
   `(org-document-title ((t (:foreground ,white :weight bold))))
   `(org-document-info ((t (:foreground ,cyan))))
   `(org-level-1 ((t (:foreground ,white :weight normal))))
   `(org-level-2 ((t (:foreground ,walnut :weight normal))))
   `(org-level-3 ((t (:foreground ,cyan :weight normal))))
   `(org-level-4 ((t (:foreground ,light-green :weight normal))))
   `(org-block ((t (:background ,bg-alt))))
   `(org-block-begin-line ((t (:foreground ,muted-gray :background ,bg-alt))))
   `(org-block-end-line ((t (:foreground ,muted-gray :background ,bg-alt))))
   `(org-code ((t (:foreground ,eucalyptus :background ,bg-alt))))
   `(org-table ((t (:foreground ,cyan))))
   `(org-meta-line ((t (:foreground ,muted-gray))))
   `(org-todo ((t (:foreground ,light-red :weight bold))))
   `(org-done ((t (:foreground ,light-green :weight bold))))
   `(org-link ((t (:foreground ,cyan :underline t))))
   `(org-bold ((t (:weight bold :foreground ,white))))
   `(org-italic ((t (:slant italic :foreground ,pale-purple))))

   ;; Org Agenda
   `(org-agenda-structure ((t (:foreground ,white :weight bold))))
   `(org-agenda-date ((t (:foreground ,cyan))))
   `(org-agenda-date-today ((t (:foreground ,walnut :weight bold))))
   `(org-agenda-done ((t (:foreground ,light-green))))
   `(org-scheduled ((t (:foreground ,muted-gray))))
   `(org-scheduled-today ((t (:foreground ,eucalyptus))))
   `(org-scheduled-previously ((t (:foreground ,light-red))))
   `(org-upcoming-deadline ((t (:foreground ,gold))))
   `(org-warning ((t (:foreground ,blood :weight bold))))
   `(org-time-grid ((t (:foreground ,muted-gray))))

   ;; Magit (Version Control)
   `(magit-diff-added ((t (:foreground ,light-green :background ,bg-alt))))
   `(magit-diff-added-highlight ((t (:foreground ,light-green :background ,hl-line-bg))))
   `(magit-diff-removed ((t (:foreground ,light-red :background ,bg-alt))))
   `(magit-diff-removed-highlight ((t (:foreground ,light-red :background ,hl-line-bg))))
   `(magit-diff-context ((t (:foreground ,walnut))))
   `(magit-diff-context-highlight ((t (:foreground ,walnut :background ,hl-line-bg))))
   `(magit-section-heading ((t (:foreground ,white :background ,dark-gray :weight normal))))
   `(magit-section-highlight ((t (:background ,hl-line-bg))))
   `(magit-header-line ((t (:background ,hl-line-bg :foreground ,white :weight normal))))
   `(magit-popup-heading ((t (:foreground ,white :weight normal))))

   ;; Paren Matching
   `(show-paren-match ((t (:background ,region-bg :foreground ,cyan :weight normal))))
   `(show-paren-mismatch ((t (:background ,blood :foreground ,white :weight normal))))

   ;; Completion (Corfu / Company)
   `(corfu-default ((t (:background ,ui-bg :foreground ,walnut))))
   `(corfu-current ((t (:background ,region-bg :foreground ,white))))
   `(company-tooltip ((t (:background ,ui-bg :foreground ,walnut))))
   `(company-tooltip-selection ((t (:background ,region-bg :foreground ,white))))

   ;; Minibuffer
   `(minibuffer-prompt ((t (:foreground ,white :weight normal))))

   ;; Dired & Dired-x
   `(dired-directory ((t (:foreground ,cyan :weight normal))))
   `(dired-symlink ((t (:foreground ,light-green :slant normal))))
   `(dired-ignored ((t (:foreground ,muted-gray))))
   `(dired-executable ((t (:foreground ,light-red))))
   `(dired-mark ((t (:foreground ,gold))))
   `(dired-marked ((t (:background ,region-bg :foreground ,white))))
   `(dired-header ((t (:foreground ,walnut :slant normal))))
   `(dired-warning ((t (:foreground ,light-red))))))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'clarity)
