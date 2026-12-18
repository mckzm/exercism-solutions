(import (rnrs))

(define (can-fast-attack? knight-awake)
  (not knight-awake))

(define (can-spy? knight-awake archer-awake prisoner-awake)
  (or knight-awake archer-awake prisoner-awake))

(define (can-signal-prisoner? archer-awake prisoner-awake)
  (and (not archer-awake) prisoner-awake))

(define (can-free-prisoner? knight-awake archer-awake prisoner-awake dog-present)
  (and (not archer-awake)
    (or dog-present (and prisoner-awake (not knight-awake)))))
