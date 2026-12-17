;; extends
; custom highlighting for type definitions (classes)
(class_definition
  name: (identifier) @type.definition)

; custom highlighting for variable definitions
([
  ; a in a = 5
  (assignment
    left: (identifier) @variable.definition)
  ; a in a += 5
  (augmented_assignment
    left: (identifier) @variable.definition)
  ; a, b in a, b = 5, 7
  (assignment
    left: (pattern_list (identifier) @variable.definition))
  ; a in self.a = 5
  (assignment
    left: (attribute
      object: (identifier) @_obj
      attribute: (identifier) @variable.member.definition))
  ; a in self.a += 5
  (augmented_assignment
    left: (attribute
      object: (identifier) @_obj
      attribute: (identifier) @variable.member.definition))
  ; a in self.a[i,j] = 5
  (assignment
    left: (subscript
      (attribute
        object: (identifier) @_obj
        attribute: (identifier) @variable.member.definition)))
  ; a in self.a[i,j] += 5
  (augmented_assignment
    left: (subscript
      (attribute
        object: (identifier) @_obj
        attribute: (identifier) @variable.member.definition)))
  ]
  (#any-of? @_obj "self" "cls")
  (#set! priority 105))

; mark the whole decorator as one attribute
([
  ; @foo.bar, @foo, @bar
  (decorated_definition
    (decorator
      "@" @attribute
      (attribute) @attribute))
  ; @foo(...), @foo.bar(...)
  (decorated_definition
    (decorator
      "@" @attribute
      (call
        function: [
          (identifier) @attribute
          (attribute) @attribute
        ])))
  ]
  (#set! priority 105))
