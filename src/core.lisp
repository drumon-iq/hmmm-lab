(in-package :hmmm)

(defparameter *canvas* nil)
(defparameter *title* "HMMM Lab")
(defparameter *window-w* 640)
(defparameter *window-h* 480)
(defparameter *solid-white* (list 255
                                  255
                                  255
                                  255))

(defparameter *solid-black* (list 0
                                  0
                                  0
                                  255))

(defun clear-canvas (&optional (color *solid-white*))
  (eval `(sdl2:set-render-draw-color
          ,*canvas*
          ,@color))
  (sdl2:render-clear *canvas*))

(defun draw-line (x1 y1 x2 y2
                  &optional
                    (color *solid-black*))
  (eval `(sdl2:set-render-draw-color
          *canvas*
          ,@color))
  (sdl2:render-draw-line *canvas* x1 y1 x2 y2))

(defun update-canvas ()
  (sdl2:render-present *canvas*))

(defmacro with-canvas-loop (&body body)
  `(sdl2:with-init (:everything)
    (sdl2:with-window (window :title ,*title*
                              :w ,*window-w*
                              :h ,*window-h*)
      (sdl2:with-renderer (renderer window)
        (setf *canvas* renderer)
        (sdl2:with-event-loop (:method :poll)
          (:quit () t)
          (:idle () ,@body))))))
