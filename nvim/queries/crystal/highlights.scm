;; extends
;;
;; The Crystal grammar's highlight query colors `foo.bar` method calls, but not
;; the `&.bar` shorthand (`items.map(&.to_s)`), which parses as a different
;; node, `implicit_object_call`. Color it like any other method call, so
;; `values.map(&.to_big_i).to_set` doesn't leave `to_big_i` uncolored.
;; `extends` keeps the upstream rules and adds this one.

(implicit_object_call
  method: (identifier) @function.call)
