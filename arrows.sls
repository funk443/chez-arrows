;;; Copyright © 2025 CToID <funk443@icloud.com>
;;;
;;; This program is free software. It comes without any warranty, to the
;;; extent permitted by applicable law. You can redistribute it and/or
;;; modify it under the terms of the Do What The Fuck You Want To Public
;;; License, Version 2, as published by Sam Hocevar. See the COPYING file
;;; for more details.

(library (arrows)

;; TODO: as~>
(export ~> ~>>)

(import (scheme))

(define-syntax ~>
  (syntax-rules ()
    ((_ expr)
     expr)
    ((_ expr (func arg ...))
     (func expr arg ...))
    ((_ expr (func))
     (func expr))
    ((_ expr func)
     (func expr))
    ((_ expr (func arg ...) others ...)
     (~> (func expr arg ...) others ...))
    ((_ expr (func) others ...)
     (~> (func expr) others ...))
    ((_ expr func others ...)
     (~> (func expr) others ...))))

(define-syntax ~>>
  (syntax-rules ()
    ((_ expr)
     expr)
    ((_ expr (func arg ...))
     (func arg ... expr))
    ((_ expr (func))
     (func expr))
    ((_ expr func)
     (func expr))
    ((_ expr (func arg ...) others ...)
     (~>> (func arg ... expr) others ...))
    ((_ expr (func) others ...)
     (~>> (func expr) others ...))
    ((_ expr func others ...)
     (~>> (func expr) others ...))))
)
