;; extends
;;
;; nvim-treesitter's Racket fold query only folds top-level forms
;; (`(program (list) @fold)`), so a long `let`, `cond`, or nested `define`
;; can't be folded on its own. Fold every bracketed form at any depth
;; instead. Forms that fit on one line never become folds (treesitter folds
;; only cover nodes spanning more than one line), so this doesn't clutter
;; the fold column with tiny folds.
;;
;; `extends` keeps the upstream pattern too; it overlaps with `(list)` below,
;; which is harmless (the same range just maps to the same fold).

(list) @fold        ; ( … ) and [ … ] and { … }
(vector) @fold      ; #( … )
(hash) @fold        ; #hash( … )
(structure) @fold   ; #s( … )
(block_comment) @fold ; #| … |#
(here_string) @fold
