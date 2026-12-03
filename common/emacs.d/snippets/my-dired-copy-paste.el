;; -*- lexical-binding: t; -*-
;;; my-dired-copy-paste.el --- Modern File Clipboard (Nuke Option)

(require 'dired)

(defvar my-dired-clipboard nil)
(defvar my-dired-clipboard-action nil)

;;;###autoload
(defun my-dired-copy-paste-do-cut ()
  "Store marked files for moving."
  (interactive)
  (setq my-dired-clipboard (dired-get-marked-files nil nil nil t)
        my-dired-clipboard-action 'cut)
  (message "Cut %d item(s)" (length my-dired-clipboard)))

;;;###autoload
(defun my-dired-copy-paste-do-copy ()
  "Store marked files for copying."
  (interactive)
  (setq my-dired-clipboard (dired-get-marked-files nil nil nil t)
        my-dired-clipboard-action 'copy)
  (message "Copied %d item(s)" (length my-dired-clipboard)))

;;;###autoload
(defun my-dired-copy-paste-do-paste ()
  "Paste files and instantly rebuild the buffer to prevent Dirvish layout panics."
  (interactive)
  (unless my-dired-clipboard
    (user-error "Clipboard is empty!"))

  (let* ((target-dir (file-name-as-directory (expand-file-name default-directory)))
         (errors 0))

    ;; 1. Perform the paste
    (dolist (src my-dired-clipboard)
      (let ((dest (expand-file-name (file-name-nondirectory src) target-dir)))
        (condition-case err
            (if (eq my-dired-clipboard-action 'cut)
                (rename-file src dest t)
              (if (file-directory-p src)
                  (copy-directory src dest t t t)
                (copy-file src dest t)))
          (error
           (setq errors (1+ errors))
           (message "Failed on %s: %s" (file-name-nondirectory src) err)))))

    ;; 2. Clear clipboard
    (when (eq my-dired-clipboard-action 'cut)
      (setq my-dired-clipboard nil
            my-dired-clipboard-action nil))

    ;; 3. THE NUKE OPTION
    ;; Instantly replace the current buffer with a newly generated one.
    ;; You already enabled 'dired-find-alternate-file in your base_cfg.org
    (dired-find-alternate-file target-dir)

    (if (> errors 0)
        (message "Pasted with %d error(s)." errors)
      (message "Successfully pasted into %s" target-dir))))

(provide 'my-dired-copy-paste)
