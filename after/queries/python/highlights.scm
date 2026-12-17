;; extends
; custom highlighting for type definitions (classes), creates group `class.definition`
(class_definition
  ; Foo in class Foo(...)
  name: (identifier) @cc_class.definition)

; custom highlighting for variable definitions, creates groups `variable.definition` and `variable.member.definition`
([
  ; a in a = 5
  (assignment
    left: (identifier) @cc_variable.definition)
  ; a in a += 5
  (augmented_assignment
    left: (identifier) @cc_variable.definition)
  ; a, b in a, b = 5, 7
  (assignment
    left: (pattern_list (identifier) @cc_variable.definition))
  ; a in self.a = 5
  (assignment
    left: (attribute
      object: (identifier) @_obj
      attribute: (identifier) @cc_variable.member.definition))
  ; a in self.a += 5
  (augmented_assignment
    left: (attribute
      object: (identifier) @_obj
      attribute: (identifier) @cc_variable.member.definition))
  ; a in self.a[i,j] = 5
  (assignment
    left: (subscript
      (attribute
        object: (identifier) @_obj
        attribute: (identifier) @cc_variable.member.definition)))
  ; a in self.a[i,j] += 5
  (augmented_assignment
    left: (subscript
      (attribute
        object: (identifier) @_obj
        attribute: (identifier) @cc_variable.member.definition)))
  ]
  (#any-of? @_obj "self" "cls")
  (#set! priority 105))

; mark the whole decorator as one attribute
([
  ; @foo.bar, @foo, @bar
  (decorated_definition
    (decorator
      "@" @cc_decorator
      (attribute) @cc_decorator))
  ; @foo(...), @foo.bar(...)
  (decorated_definition
    (decorator
      "@" @cc_decorator
      (call
        function: [
          (identifier) @cc_decorator
          (attribute) @cc_decorator
        ])))
  ]
  (#set! priority 105))
