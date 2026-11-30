(local lpeg (require :lpeg))

(local {: P : S : R} lpeg)
(local {: C : Ct : Cg} lpeg)

(local space (S " "))
(local spaces (^ space 1))
(local not-space (- 1 space))
(local alphabet (R "az" "AZ"))

(local double-or-single-dash (+ (P "--") (P "-")))
(local option-key (* double-or-single-dash (^ alphabet 1)))
(local not-space-nor-dash (- 1 (+ space (P "-"))))
(local option-value (* not-space-nor-dash (^ not-space 0)))

(local option (* (C option-key) spaces (C option-value)))

(local capture-values
       (lpeg.match (* (Ct (* option (^ (* spaces option) 0))) (- (P 1)))
                   "--foo 1  --bar 2  -bar 3"))

(if capture-values
    (each [_ v (ipairs capture-values)]
      (print v))
    (print "!!! Can't match it !!!"))
