(import (rnrs))

(define (exchange-money budget exchange-rate)
  (/ budget exchange-rate))

(define (get-change budget exchanging-value)
  (- budget exchanging-value))

(define (get-value-of-bills denomination number-of-bills)
  (* number-of-bills denomination))

(define (get-number-of-bills amount denomination)
  (exact (div amount denomination)))

(define (get-leftover-of-bills amount denomination)
  (exact (mod amount denomination)))

(define (exchangeable-value budget exchange-rate spread denomination)
  (exact
    (get-value-of-bills
      denomination
      (get-number-of-bills
        (exchange-money
          budget
          (+ exchange-rate (* exchange-rate (/ spread 100))))
        denomination))))
