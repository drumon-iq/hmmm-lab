(defpackage :test-simulation
  (:use :cl)
  (:export #:run))

(in-package :test-simulation)

(defun main ()
  (hmmm:clear-canvas)
  (hmmm:draw-line 10 10 100 100)
  (hmmm:draw-line 100 100 50 200)
  (hmmm:draw-line 50 200 10 10)
  (hmmm:update-canvas))

(defun run ()
  (hmmm:with-canvas-loop
    (main)))
