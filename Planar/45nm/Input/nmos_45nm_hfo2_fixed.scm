
;; Defined Parameters:

;; Contact Sets:
(sdegeo:define-contact-set "source" 4 (color:rgb 1 0 0 )"##" )
(sdegeo:define-contact-set "drain" 4 (color:rgb 0 1 0 )"##" )
(sdegeo:define-contact-set "gate" 4 (color:rgb 0 0 1 )"##" )
(sdegeo:define-contact-set "body" 4 (color:rgb 1 0 1 )"##" )

;; Work Planes:
(sde:workplanes-init-scm-binding)

;; Defined ACIS Refinements:
(sde:refinement-init-scm-binding)

;; Reference/Evaluation Windows:
(sdedr:define-refeval-window "Win.Source" "Rectangle" (position 0 0 0) (position 0.1 0.03 0))
(sdedr:define-refeval-window "Win.Drain" "Rectangle" (position 0.145 0 0) (position 0.245 0.03 0))
