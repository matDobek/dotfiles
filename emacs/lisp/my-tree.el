;;; my-tree.el --- File tree sidebar (treemacs) -*- lexical-binding: t -*-

(defvar my/treemacs-root-directory
  (file-truename default-directory)
  "Directory Treemacs should use as the single workspace root.")

(defun my/treemacs-git-worktree-p (directory)
  "Return non-nil when DIRECTORY is inside a valid Git worktree."
  (eq 0 (call-process "git" nil nil nil
                      "-C" directory
                      "rev-parse"
                      "--is-inside-work-tree")))

(defun my/treemacs-set-git-mode-for-directory (directory)
  "Enable Treemacs Git status only when DIRECTORY is a valid Git worktree."
  (treemacs-git-mode
   (if (my/treemacs-git-worktree-p directory) 'deferred -1)))

(defun my/treemacs-toggle-current-directory ()
  "Toggle Treemacs, using `my/treemacs-root-directory' as its only project."
  (interactive)
  (require 'treemacs)
  (let ((source-file (buffer-file-name)))
    (pcase (treemacs-current-visibility)
      ('visible (delete-window (treemacs-get-local-window)))
      (_
       (let* ((path (treemacs-canonical-path my/treemacs-root-directory))
              (name (treemacs--filename path)))
         (my/treemacs-set-git-mode-for-directory path)
         (treemacs--show-single-project path name)
         (when (and source-file
                    (file-in-directory-p (file-truename source-file) path))
           (treemacs-goto-file-node source-file)))))))

(use-package treemacs
  :defer t
  :config
  (setq treemacs-width 32
        treemacs-follow-after-init t
        treemacs-is-never-other-window nil ; let C-h/C-l move into the sidebar
        treemacs-show-hidden-files t
        treemacs-no-png-images t)         ; terminal-friendly
  (treemacs-follow-mode 1)
  (treemacs-filewatch-mode 1))

(use-package treemacs-evil
  :after (treemacs evil))

;; C-p toggles the tree (NERDTree-style).
;; Bind in evil states too — evil's normal-state map shadows the global one
;; (C-p is bound to evil-paste-pop by default).
(global-set-key (kbd "C-p") #'my/treemacs-toggle-current-directory)
(with-eval-after-load 'evil
  (define-key evil-normal-state-map (kbd "C-p") #'my/treemacs-toggle-current-directory)
  (define-key evil-visual-state-map (kbd "C-p") #'my/treemacs-toggle-current-directory)
  (define-key evil-motion-state-map (kbd "C-p") #'my/treemacs-toggle-current-directory))

;; Also expose via leader for discoverability.
(with-eval-after-load 'general
  (my/leader
    "tt" '(my/treemacs-toggle-current-directory :which-key "toggle tree")
    "tf" '(treemacs-find-file :which-key "reveal file in tree")))

(provide 'my-tree)
;;; my-tree.el ends here
