;; -*- lexical-binding: t; -*-
;; Fold specific Org-mode block types on file startup.

(defvar my-org-startup-folded-blocks '("comment")
  "List of Org block types (strings, case-insensitive) to fold on startup.
Example: '(\"comment\" \"quote\" \"example\")")

(defun my-org-fold-startup-blocks ()
  "Fold all Org blocks matching `my-org-startup-folded-blocks' on startup."
  (interactive)
  (when my-org-startup-folded-blocks
    (save-excursion
      (goto-char (point-min))
      (let ((case-fold-search t)
            (begin-re (format "^[ \t]*#\\+begin_\\(%s\\)\\b"
                              (regexp-opt my-org-startup-folded-blocks))))
        (while (re-search-forward begin-re nil t)
          (let ((block-type (match-string 1))
                (fold-start (line-end-position)))
            (when (re-search-forward
                   (format "^[ \t]*#\\+end_%s\\b" (regexp-quote block-type))
                   nil t)
              (org-fold-region fold-start (line-end-position) t 'block))))))))

(add-hook 'org-mode-hook #'my-org-fold-startup-blocks)

(provide 'my-org-fold-blocks)
;; my-org-fold-blocks.el --> END OF FILE
