;; Indentation rules for Crystal, used by nvim-treesitter's `indentexpr()`
;; (turned on for Crystal buffers in plugins.lua). Neither Neovim nor the
;; Crystal grammar repo provides any, so without this a new line just copies
;; the previous line's indent. Modeled on nvim-treesitter's Ruby rules, with
;; Crystal's node names (from crystal-lang-tools/tree-sitter-crystal).
;;
;; @indent.begin  : lines inside this node are indented one level
;; @indent.end    : the line holding this token goes back out a level
;; @indent.branch : this line lines up with the start of its parent block

[
  (module_def)
  (class_def)
  (struct_def)
  (enum_def)
  (lib_def)
  (c_struct_def)
  (union_def)
  (annotation_def)
  (macro_def)
  (method_def)
  (if)
  (unless)
  (case)
  (select)
  (while)
  (until)
  (begin)
  (block)
  (array)
  (hash)
  (tuple)
  (named_tuple)
  (argument_list)
] @indent.begin

[
  "end"
  ")"
  "}"
  "]"
] @indent.end

[
  "end"
  ")"
  "}"
  "]"
  (elsif)
  (else)
  (when)
  (in)
  (rescue)
  (ensure)
] @indent.branch

(comment) @indent.ignore
