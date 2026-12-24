
;; Defined Parameters:

;; Contact Sets:
(sdegeo:define-contact-set "source" 4 (color:rgb 1 0 0 )"##" )
(sdegeo:define-contact-set "drain" 4 (color:rgb 0 1 0 )"##" )
(sdegeo:define-contact-set "gate" 4 (color:rgb 0 0 1 )"##" )

;; Work Planes:
(sde:workplanes-init-scm-binding)

;; Defined ACIS Refinements:
(sde:refinement-init-scm-binding)

;; Reference/Evaluation Windows:
(sdedr:define-refeval-window "Win.Source" "Cuboid" (position 0 0 0) (position 0.02 0.01 0.01))
(sdedr:define-refeval-window "Win.Drain" "Cuboid" (position 0.035 0 0) (position 0.055 0.01 0.01))
(sdedr:define-refeval-window "Win.Mesh" "Cuboid" (position 0 -0.012 -0.012) (position 0.055 0.022 0.022))
