(defsystem "hmmm"
  :description "A Project all about exploring math visually"
  :version "alpha"
  :author "Arif D. B. R. <arifdbr@gmail.com>"
  :license "GPL 3"
  :depends-on ("sdl2")
  :components ((:file "src/packages")
               (:file "src/core" :depends-on ("src/packages"))
               (:file "simulations/test" :depends-on ("src/core"))))
