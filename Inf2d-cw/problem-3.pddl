(define (problem flying-doctor-problem-3)
    (:domain flying-doctor)
    (:objects 
        zog gadabout - courier
        pink-dragon green-dragon blue-dragon purple-dragon - patient
        peppermint bandage plaster stethoscope cough-syrup healing-balm - item
        n1 n2 n3 n4 n5 n6 n7 n8 n9 n10 n11 n12 n13 - node
    )
    
    (:init
        (road n1 n2) (road n2 n1)
        (road n1 n6) (road n6 n1)
        (road n1 n9) (road n9 n1)
        (road n1 n12)
        (road n2 n3) (road n3 n2)
        (road n3 n4)
        (road n4 n5)
        (road n5 n2)
        (road n5 n6)
        (road n6 n7) (road n7 n6)
        (road n7 n8) (road n8 n7)
        (road n9 n10) (road n10 n9)
        (road n11 n9)
        (road n12 n11)
        (road n12 n13) (road n13 n12)

        (courier-at zog n9)
        (courier-at gadabout n10)

        (gift-shop n13)
        (princess-node n8)
        (= (no-of-gifts-delivered) 0)

        (patient-at pink-dragon n5)
        (patient-at green-dragon n7)
        (patient-at blue-dragon n10)
        (patient-at purple-dragon n11)

        (serves n12 peppermint)
        (serves n3 bandage) (serves n3 cough-syrup)
        (serves n2 plaster) (serves n2 healing-balm)
        (serves n6 stethoscope)

        (order-placed blue-dragon peppermint) 
        (order-placed blue-dragon bandage)
        (order-placed pink-dragon plaster)
        (order-placed green-dragon stethoscope) 
        (order-placed green-dragon cough-syrup)
        (order-placed purple-dragon healing-balm)
    )


    (:goal (and
        (order-cleared blue-dragon peppermint) 
        (order-cleared blue-dragon bandage)
        (order-cleared pink-dragon plaster) 
        (order-cleared green-dragon stethoscope) 
        (order-cleared green-dragon cough-syrup)
        (order-cleared purple-dragon healing-balm)
        (bought-gift zog)
        (bought-gift gadabout)
        (gift-delivered zog)
        (gift-delivered gadabout)
    ))
)