;; -*- lexical-binding: t; -*-
;; Opens a dedicated bottom window containing an Org-mode table for rapid
;; options trade calculations. Given an entry price and contract count, it
;; automatically computes total position cost, a -20% stop-loss level, and
;; take-profit targets (+24%, +30%, and +40%) whenever TAB or RET is pressed.
;; Places the cursor directly on the Entry cell and binds C-c q to close the
;; window quickly.

(defvar my-quick-trade-calc-mode-map
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "TAB")
                (lambda () (interactive)
                  (org-table-recalculate t)
                  (org-table-next-field)))
    (define-key map (kbd "<tab>")
                (lambda () (interactive)
                  (org-table-recalculate t)
                  (org-table-next-field)))
    (define-key map (kbd "RET")
                (lambda () (interactive)
                  (org-table-recalculate t)))
    (define-key map (kbd "<return>")
                (lambda () (interactive)
                  (org-table-recalculate t)))
    (define-key map (kbd "C-c q") #'delete-window)
    map)
  "Keymap for `my-quick-trade-calc-mode'")

(define-minor-mode my-quick-trade-calc-mode
  "Buffer-local minor mode for the quick trade calculator"
  :init-value nil
  :lighter " TradeCalc"
  :keymap my-quick-trade-calc-mode-map)

(defun my-quick-trade-calc ()
  "Open quick trade calculator window at Entry cell"
  (interactive)
  (let ((buf (get-buffer-create "*Quick Trade Calc*")))
    (pop-to-buffer buf '((display-buffer-at-bottom) (window-height . 10)))
    (org-mode)
    (my-quick-trade-calc-mode 1)
    (erase-buffer)
    (insert
     "|-------+------+--------+-------+-------+-------+-------|\n"
     "| Entry | Cons | Cost   | Stop  | TP1.2 | TP1.5 | TP2.0 |\n"
     "| ($)   | (#)  | ($)    | (-20%)| (+24%)| (+30%)| (+40%)|\n"
     "|-------+------+--------+-------+-------+-------+-------|\n"
     "|       |    1 |   0.00 |  0.00 |  0.00 |  0.00 |  0.00 |\n"
     "|-------+------+--------+-------+-------+-------+-------|\n"
     "#+TBLFM: $3=$1*$2*100;%.2f :: $4=$1*0.80;%.2f :: $5=$1*1.24;%.2f :: $6=$1*1.30;%.2f :: $7=$1*1.40;%.2f\n"
     "\nC-c q → quit calc\n")
    ;; Jump directly to the Entry cell (row 5, column 1)
    (goto-char (point-min))
    (forward-line 4)
    (org-table-goto-column 1)))

(global-set-key (kbd "C-c t") #'my-quick-trade-calc)

(provide 'my-quick-trade-calc)
;; my-quick-trade-calc.el --> END OF FILE
