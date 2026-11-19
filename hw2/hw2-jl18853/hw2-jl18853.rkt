#lang r5rs

;;; (define (inc a) (+ a 1))
;;; (define (dec a) (- a 1))

(define (chain funcslist v)
  (if (null? funcslist) 
        v
        (chain (cdr funcslist) ((car funcslist) v))))

;;; (display (chain (list dec dec dec) 5))
;;; (newline)

; problem 2

(define (chainodd funcslist v)
    (if (null? funcslist) 
        v
        (if (odd? v) 
            (chainodd (cdr funcslist) ((car funcslist) v))
            (chainodd (cdr funcslist) v))))

;;; (display (chainodd (list dec dec dec) 5))
;;; (newline)
; problem 3

(define (mapif pred func inputlist)
    (if (null? inputlist) 
        '()
        (if (pred (car inputlist)) 
            (cons (func (car inputlist)) (mapif pred func (cdr inputlist)))
            (cons (car inputlist) (mapif pred func (cdr inputlist))))))

;;; (display (mapif (lambda (x) (< x 5)) (lambda(x) (+ x 6)) '(1 4 2 5 3 6 4 7)))
;;; (newline)
;;; (display (mapif (lambda (x) (not (equal? x #f))) (lambda (x) (not x)) '(#t #t #f #t #f)))
;;; (newline)
; problem 4
(define (revmapif pred func inputlist)
  (if (null? inputlist)
      '()
        (append
        (revmapif pred func (cdr inputlist))
        (list (if (pred (car inputlist))
                 (func (car inputlist))
                 (car inputlist))))))

;;; (display (revmapif (lambda (x) (< x 5)) (lambda(x) (+ x 6)) '(1 4 2 5 3 6 4 7)))
;;; (newline)
; problem 5
(define (myreverse inputlist)
    (revmapif (lambda (x) #t) (lambda (x) x) inputlist))

;;; (display (myreverse '(1 2 3 4 5)))
;;; (display (myreverse '(1 #f 3 #t 5)))
;;; (newline)
; problem 6
(define (interleave x y)
  (if (null? x) y
      (if (null? y) x
          (cons (car x)
                (cons (car y) (interleave (cdr x) (cdr y)))))))

(define (interleave_outer x y)
  (interleave x (myreverse y)))

;;; (display (interleave_outer '(a b c) '(1 2 3 4 5)))
;;; (newline)
; problem 7
(define (count_occurrences list x)
    (if (null? list) 
        0
        (if (equal? (car list) x) 
            (+ (count_occurrences (cdr list) x) 1)
            (+ (count_occurrences (cdr list) x) 0))))

;;; (display (count_occurrences '(1 2 3 2 4) 2))
;;; (newline)