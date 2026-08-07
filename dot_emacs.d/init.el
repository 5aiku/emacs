;; ==================
;; PACKAGE MANAGEMENT
;; ==================

;; Initialize package sources from MELPA repository.
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; Fetch package list if it's not present (useful for fresh installs on new machines).
(unless package-archive-contents
  (package-refresh-contents))

;; Emacs 29+ has use-package built-in. For older versions, this ensures it's installed.
(unless (package-installed-p 'use-package)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t) ; Always install packages if they are missing.

;; ===============
;; UI & MINIMALISM
;; ===============

;; Disable unnecessary UI bloat for a cleaner experience.
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(fringe-mode 0)

;; Set font and load my custom theme.
(set-frame-font "IBM Plex Mono Regular-13" nil t)
(load-theme 'clarity t)

;; Smooth pixel-level precision scrolling without kinetic momentum.
(pixel-scroll-precision-mode 1)
(setq pixel-scroll-precision-use-momentum nil
      mouse-wheel-progressive-speed nil)

;; Highlight current line.
(global-hl-line-mode 1)
(global-display-line-numbers-mode)
(setq display-line-numbers-type 'relative)

;; Disable bold and italics globally.
(defun my/disable-bold-and-italics ()
  "Force all faces to drop bold weights and italic slants."
  (mapc (lambda (face)
          (when (facep face)
            (set-face-attribute face nil :weight 'normal :slant 'normal)))
        (face-list)))
(my/disable-bold-and-italics)
(add-hook 'after-load-theme-hook #'my/disable-bold-and-italics)

;; =============
;; CORE BEHAVIOR
;; =============

;; Make Emacs stop creating stupid ass useless junk files everywhere.
(setq make-backup-files nil
      auto-save-default nil
      create-lockfiles nil)

;; Store Emacs custom variables in a separate file to keep init.el clean.
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file))

;; Set cross-platform default directory (fallback to home if C:/Code doesn't exist).
(let ((win-dir "C:/vault"))
  (setq default-directory (if (file-exists-p win-dir) win-dir "~/")))

;; Clean up whitespace automatically on save.
(add-hook 'before-save-hook 'delete-trailing-whitespace)

;; Disable ring bell on Windows. Who came up with this bullshit?
(when (eq system-type 'windows-nt)
  (setq ring-bell-function 'ignore))

;; ===========================
;; TEXT MANIPULATION & EDITING
;; ===========================

;; Stolen from Tsoding's config.
(defun rc/duplicate-line ()
  "Duplicate current line"
  (interactive)
  (let ((column (- (point) (point-at-bol)))
        (line (let ((s (thing-at-point 'line t)))
                (if s (string-remove-suffix "\n" s) ""))))
    (move-end-of-line 1)
    (newline)
    (insert line)
    (move-beginning-of-line 1)
    (forward-char column)))

(global-set-key (kbd "C-,") 'rc/duplicate-line)

(use-package move-text
  :bind
  ("M-p" . move-text-up)
  ("M-n" . move-text-down))

(use-package expand-region
  :bind ("C-=" . er/expand-region))

(use-package multiple-cursors
  :bind
  ("C-S-c C-S-c" . mc/edit-lines)
  ("C->"         . mc/mark-next-like-this)
  ("C-<"         . mc/mark-previous-like-this)
  ("C-c C-<"     . mc/mark-all-like-this)
  ("C-\""        . mc/skip-to-next-like-this)
  ("C-:"         . mc/skip-to-previous-like-this))

(use-package yasnippet
  :config
  (yas-global-mode 1))

;; ==================================
;; DEVELOPMENT (C, Rust, Go, Git, Js)
;; ==================================

(use-package magit
  :bind ("C-x g" . magit-status))

(setq c-basic-offset 4)
(c-set-offset 'substatement-open 0)

(use-package rust-mode
  :config
  (setq indent-tabs-mode nil
        tab-width 4
        rust-indent-offset 4))

;; Smart compilation workflow.
(global-set-key (kbd "C-c c") 'compile)

(defvar my-project-compile-dir nil
  "Path to the root of the project to compile.")

(defun set-compile-dir (dir)
  "Set the directory to build the project"
  (interactive "DProvide project's root directory: ")
  (setq my-project-compile-dir dir)
  (message "Build directory was set: %s" dir))

(defun my-smart-compile ()
  "Run compilation from the manually set directory."
  (interactive)
  (if my-project-compile-dir
      (let ((default-directory my-project-compile-dir))
        (call-interactively 'compile))
    (error "Directory not set! Call M-x set-compile-dir first")))

(global-set-key (kbd "<f5>") 'my-smart-compile)

;; Compilation error navigation. Crazy AI generated Lisp. I have no idea how it works but it does.
(defun my-compilation-has-errors-p ()
  "Returns t if there is at least one error in the compilation buffer."
  (let ((err-face (if (boundp 'compilation-error-face) compilation-error-face 'compilation-error)))
    (catch 'found
      (dotimes (i 2)
        (let ((pos (point-min)))
          (when (memq err-face (ensure-list (get-text-property pos 'font-lock-face)))
            (throw 'found t))
          (while (setq pos (next-single-property-change pos 'font-lock-face))
            (when (memq err-face (ensure-list (get-text-property pos 'font-lock-face)))
              (throw 'found t))))
        (if (and (= i 0) (fboundp 'compilation--ensure-parse))
            (save-excursion (compilation--ensure-parse (point-max)))
          (throw 'found nil))))))

(defun my-compilation-smart-next-error (&optional n)
  "Smart jump to next error or warning."
  (interactive "p")
  (let ((compilation-skip-threshold (if (my-compilation-has-errors-p) 2 1)))
    (compilation-next-error (or n 1))))

(defun my-compilation-smart-previous-error (&optional n)
  "Smart jump to previous error or warning."
  (interactive "p")
  (let ((compilation-skip-threshold (if (my-compilation-has-errors-p) 2 1)))
    (compilation-previous-error (or n 1))))

(with-eval-after-load 'compile
  (define-key compilation-mode-map (kbd "TAB") #'my-compilation-smart-next-error)
  (define-key compilation-mode-map (kbd "<backtab>") #'my-compilation-smart-previous-error))

;; ============================
;; FILE MANAGEMENT (Dired) & AI
;; ============================

(use-package dired
  :ensure nil ; Built-in package
  :hook ((dired-mode . dired-omit-mode)
         (dired-mode . dired-hide-details-mode))
  :bind (:map dired-mode-map ("DEL" . dired-up-directory))
  :config
  (setq dired-dwim-target t
        dired-recursive-deletes 'always
        dired-recursive-copies 'always
        dired-kill-when-opening-new-dired-buffer t
        completion-styles '(flex basic partial-completion)
        global-auto-revert-non-file-buffers t
        auto-revert-verbose nil)

;; OS specific ls flags
  (if (or (eq system-type 'gnu/linux) (eq system-type 'berkeley-unix))
      (setq dired-listing-switches "-ahl --group-directories-first")
    (require 'ls-lisp)
    (setq ls-lisp-use-insert-directory-program nil
          ls-lisp-dirs-first t
          dired-listing-switches "-ahl")))

(use-package dired-x :ensure nil)

(use-package dired-subtree
  :bind (:map dired-mode-map
              ("<tab>" . dired-subtree-toggle)
              ("TAB"   . dired-subtree-toggle)))

(defun my/read-gptel-key ()
  "Reads the API key from a local, non-versioned file."
  (let ((key-file (expand-file-name "~/.gptel-key")))
    (if (file-exists-p key-file)
        (with-temp-buffer
          (insert-file-contents key-file)
          (string-trim (buffer-string)))
      (error "API key file not found: %s" key-file))))

(use-package gptel
  :bind ("C-c g" . gptel-menu)
  :config
  (gptel-make-openai "openrouter"
    :host "openrouter.ai"
    :endpoint "/api/v1/chat/completions"
    :stream t
    :key #'my/read-gptel-key
    :models '("anthropic/claude-sonnet-5"))

  (setq-default gptel-backend (gptel-get-backend "openrouter")
                gptel-model "openai/gpt-4o-mini"))

;; ==========================
;; ORG MODE (MY SECOND BRAIN)
;; ==========================
