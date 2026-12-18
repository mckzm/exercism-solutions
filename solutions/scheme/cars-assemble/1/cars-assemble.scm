(import (rnrs))

(define (success-rate speed)
  (cond
    ((<= speed 0) 0.0)
    ((<= speed 4) 1.0)
    ((<= speed 8) 0.9)
    ((= speed 9) 0.8)
    ((>= speed 10) 0.77)))

(define (production-rate-per-hour speed)
  (* speed (success-rate speed) 221))

(define (working-items-per-minute speed)
  (/ (production-rate-per-hour speed) 60))
