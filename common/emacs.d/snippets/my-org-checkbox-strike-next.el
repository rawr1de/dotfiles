;; -*- lexical-binding: t; -*-
;;
;; Automatically toggles Org-mode strikethrough formatting (+...+) on the
;; checkbox directly beneath the "Hard stopped due to trade failure?" item.
;; When that trigger checkbox is ticked [X], the unchecked checkbox on the
;; immediately following line is wrapped in +...+. When the trigger checkbox
;; is unticked [ ], the +...+ markers are removed from that following line.
;; All other checkboxes and lists are left untouched.

(require 'subr-x)

(declare-function org-at-item-checkbox-p "org-list")

(defun my-org-checkbox-strike-next ()
  "Toggle strikethrough on next checkbox when hard stopped is ticked"
  (when (org-at-item-checkbox-p)
    (save-excursion
      (beginning-of-line)
      (when (looking-at (concat "^[ \t]*[-+*] \\[\\([ X]\\)\\] "
                                (regexp-quote "Hard stopped due to trade failure?")))
        (let ((checked (string= (match-string 1) "X")))
          (when (and (= (forward-line 1) 0)
                     (looking-at "^\\([ \t]*[-+*] \\[[ X-]\\] \\)\\(.*\\)$"))
            (let ((beg (match-beginning 0))
                  (end (match-end 0))
                  (prefix (match-string 1))
                  (text (string-trim-right (match-string 2))))
              (cond
               ((and checked
                     (not (and (string-prefix-p "+" text)
                               (string-suffix-p "+" text))))
                (delete-region beg end)
                (goto-char beg)
                (insert prefix "+" text "+"))
               ((and (not checked)
                     (> (length text) 2)
                     (string-prefix-p "+" text)
                     (string-suffix-p "+" text))
                (delete-region beg end)
                (goto-char beg)
                (insert prefix (substring text 1 -1)))))))))))

(add-hook 'org-checkbox-statistics-hook #'my-org-checkbox-strike-next)

(provide 'my-org-checkbox-strike-next)
;; my-org-checkbox-strike-next.el --> END OF FILE
