(import (rnrs))

(define (today birds)
  (if (null? birds) #f (car birds)))

(define (increment-day-count birds)
  (if (today birds)
    (cons (+ 1 (car birds)) (cdr birds))
    '(1)))

(define (has-day-without-birds? birds)
  (cond
    ((null? birds) #f)
    ((zero? (car birds)) #t)
    (else (has-day-without-birds? (cdr birds)))))
    

(define (total birds)
  (cond
    ((null? birds) 0)
    (else (+ (car birds) (total (cdr birds))))))

(define (busy-days birds)
  (cond
    ((null? birds) 0)
    (else (+
      (if (>= (car birds) 5) 1 0)
            (busy-days (cdr birds))))))
        

(define (fix-counts birds)
  (cond
    ((null? birds) birds)
    (else (cons (+ 1 (car birds)) (fix-counts (cdr birds))))))
