;;; --- WAYLAND SCRATCHPAD & CLIPBOARD LOGGER ---  -*- lexical-binding: t; -*-
;; Spawns a floating scratchpad buffer. Committing (C-c v) copies the text
;; to the Wayland clipboard, permanently logs it to ~/.emacs.d/.spad_hist,
;; and safely destroys the frame. Quick access to history via (C-c h).

;;; Code:

;;; --- KEYMAP DEFINITION ---
(defvar my-scratchpad-minor-mode-map
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "C-c v") #'my-scratchpad-commit)
    ;; Changed to C-c h to avoid Org-mode babel conflicts.
    ;; C-c <single-letter> is strictly reserved for users/custom tools.
    (define-key map (kbd "C-c h") #'my-scratchpad-open-history)
    map)
  "Keymap for `my-scratchpad-minor-mode'.")


;;; --- CORE FUNCTIONALITY ---

(defun my-scratchpad-commit ()
  "Copy scratchpad text to Wayland clipboard, log to history, and close frame."
  (interactive)
  (goto-char (point-min))
  (if (search-forward "---" nil t)
      (forward-line 1)
    (goto-char (point-min)))

  (let ((text (string-trim (buffer-substring-no-properties (point) (point-max)))))
    (when (> (length text) 0)
      (write-region (concat (format-time-string "[%Y-%m-%d] --- [%H:%M:%S]\n") text "\n\n")
                    nil (expand-file-name ".spad_hist" user-emacs-directory) 'append)
      (with-temp-buffer
        (insert text)
        (call-process-region (point-min) (point-max) "wl-copy" nil nil nil))))

  (set-buffer-modified-p nil)
  (erase-buffer)
  (delete-frame))


;;; --- HISTORY VIEWER ---

(defun my-scratchpad-open-history ()
  "Open the scratchpad history file in another window."
  (interactive)
  (let ((hist-file (expand-file-name ".spad_hist" user-emacs-directory)))
    (if (file-exists-p hist-file)
        (find-file-other-window hist-file)
      (message "No scratchpad history entries yet."))))


;;; --- ENVIRONMENT CONSTRAINTS ---

(define-minor-mode my-scratchpad-minor-mode
  "Enforces strict rules for the Wayland scratchpad."
  :init-value nil
  :lighter " Scratch"
  (when my-scratchpad-minor-mode
    (auto-fill-mode -1)
    (visual-line-mode 1)
    (setq-local word-wrap t)
    (when (bound-and-true-p whitespace-mode)
      (whitespace-mode -1))
    (when (bound-and-true-p display-fill-column-indicator-mode)
      (display-fill-column-indicator-mode -1))))


;;; --- FRAME INITIALIZATION ---

(defun my-spawn-scratchpad ()
  "Setup the floating scratchpad environment."
  (interactive)
  (switch-to-buffer (get-buffer-create "*Scratchpad*"))

  (org-mode)
  (my-scratchpad-minor-mode 1)
  (set-frame-parameter nil 'buffer-predicate (lambda (buf) (eq buf (current-buffer))))

  (when (= (buffer-size) 0)
    (insert "type text, COPY/CLOSE: [C-c v] | VIEW HISTORY: [C-c h]\n\n---\n\n"))
  (goto-char (point-max))

  (run-at-time 0.05 nil (lambda ()
                          (when (fboundp 'xah-fly-insert-mode-activate)
                            (xah-fly-insert-mode-activate)))))

(provide 'my-scratchpad)
;;; my-scratchpad.el ends here
