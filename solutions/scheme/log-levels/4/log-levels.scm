(import (rnrs))

(define (log-level line)
  (substring line 1 (- (string-contains line ":") 1)))

(define (message line)
  (substring line (+ (string-contains line ":") 2)))

(define (reformat line)
  (string-append (message line)
                 " ("
                 (string-downcase (log-level line))
                 ")"))

(define (short-format line)
  (cond ((string=? (log-level line) "INFO")
         (short-format-line 1 line))
        ((string=? (log-level line) "WARNING")
         (short-format-line 2 line))
        ((string=? (log-level line) "ERROR")
         (short-format-line 3 line))))

(define (short-format-line level-code line)
  (string-append (number->string level-code) ":" (message line)))
    

(define (long-format short-line)
  (cond ((string=? (get-error-code short-line) "1")
         (string-append "[INFO]" ": " (short-format-message short-line)))
        ((string=? (get-error-code short-line) "2")
         (string-append "[WARNING]" ": " (short-format-message short-line)))
        ((string=? (get-error-code short-line) "3")
         (string-append "[ERROR]" ": " (short-format-message short-line)))))

(define (get-error-code short-line)
  (substring short-line 0 1))

(define (short-format-message short-line)
  (substring short-line (+ (string-contains short-line ":") 1)))
