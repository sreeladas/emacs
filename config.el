;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!

;; pip install ruff ty proselint grip
;; apt install discount go texlive jupyter gnuplot rustup

;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
(setq user-full-name "Sreela Das"
      user-mail-address "sreela.das@gmail.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-dark+)
(after! ediff
  (setq ediff-window-setup-function #'ediff-setup-windows-plain
        ediff-split-window-function #'split-window-horizontally
        ediff-diff-options "-w")

  (custom-set-faces!
    '(ediff-current-diff-A :background "#7a0000" :foreground "#ffffff")
    '(ediff-current-diff-B :background "#005f00" :foreground "#ffffff")
    '(ediff-fine-diff-A :background "#ff0000" :foreground "#ffffff" :weight bold)
    '(ediff-fine-diff-B :background "#00a000" :foreground "#ffffff" :weight bold)))

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
;; (setq org-directory "~/code/org")
;; (setq org-indent-indentation-per-level 4)

;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that could help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.


(set-keyboard-coding-system nil)


(setq evil-move-beyond-eol t)
(setq evil-move-cursor-back nil)


(global-set-key (kbd "C->")  'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)

(setq +latex-viewers '(zathura))
(setq +python-jupyter-repl-args '("--simple-prompt"))
(with-eval-after-load 'python
  (set-eglot-client! '(python-mode python-ts-mode) '("ty" "server")))
(after! flycheck
  (setq-default flycheck-disabled-checkers
                '(python-flake8 python-pylint python-mypy python-pyright python-pycompile
                  javascript-oxlint javascript-standard)))
(after! flycheck-eglot
  ;; When exclusive (the default), flycheck-eglot clears eglot-check's next-checkers.
  (setq-default flycheck-eglot-exclusive nil)
  (flycheck-add-next-checker 'eglot-check 'python-ruff)
  (flycheck-add-next-checker 'eglot-check 'javascript-eslint))
(after! apheleia
  (setf (alist-get 'python-mode apheleia-mode-alist) '(ruff-isort ruff)
        (alist-get 'python-ts-mode apheleia-mode-alist) '(ruff-isort ruff)))
(defun +eslint-fix-after-save-h ()
  (when (executable-find "eslint")
    (call-process "eslint" nil nil nil "--fix" buffer-file-name)
    (revert-buffer t t t)))
(add-hook! (typescript-ts-mode tsx-ts-mode)
  (add-hook 'after-save-hook #'+eslint-fix-after-save-h nil t))
(setq org-modern-star 'replace
      org-modern-replace-stars '("⁖" "◉" "○" "✸" "✿" "◉" "○" "✸" "✿"))
(setq doom-font (font-spec :family "Fira Code" :size 12.0)
      doom-variable-pitch-font (font-spec :family "Alegreya" :size 12.0)
      )
(setq doom-symbol-font (font-spec :family "Symbols Nerd Font Mono"))

;; Maximize emacs on load
(add-to-list 'initial-frame-alist '(fullscreen . maximized))

;; Set redo keys to C-S-/
(after! undo-fu
  (map! :map undo-fu-mode-map "C-?" #'undo-fu-only-redo))

;; Hide Emphasis markers in org-mode markup
(after! org (setq org-hide-emphasis-markers t))

(load "~/org/org-setup.el" t)

(setq treemacs-width 25)

;;;; Mouse scrolling in terminal emacs
(unless (display-graphic-p)
  ;; activate mouse-based scrolling
  (xterm-mouse-mode 1)
  (global-set-key (kbd "<mouse-4>") 'scroll-down-line)
  (global-set-key (kbd "<mouse-5>") 'scroll-up-line)
  )
;; Org Agenda
;;(package! org-super-agenda)
;;(use-package! org-super-agenda
;;  :after org-agenda
;;  :config
;;  (setq org-super-agenda-groups '((:auto-dir-name t)))
;;  (org-super-agenda-mode))


;; MacOS add path vars to emacs shell
(when (or (memq window-system '(mac ns x)) (daemonp))
  (require 'exec-path-from-shell)
  (add-to-list 'exec-path-from-shell-variables "PYTHONPATH")
  (exec-path-from-shell-initialize))
(setq auth-sources '("~/.authinfo"))
;;(setq vterm-module-cmake-args "-DUSE_SYSTEM_LIBVTERM=yes")

(add-hook! '(js-base-mode-hook typescript-ts-base-mode-hook) #'rainbow-mode)

;; Editorconfig
(after! editorconfig
  (add-to-list 'editorconfig-indentation-alist '(coffee-mode coffee-tab-width)))
