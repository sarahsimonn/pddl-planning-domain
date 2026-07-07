(define (domain flying-doctor)
    (:requirements :adl)

    (:types node courier item patient)

    (:predicates 
        (road ?from - node ?to - node)
        (courier-at ?c - courier ?n - node)
        (patient-at ?p - patient ?n - node)
        (picked-up ?c - courier ?i - item)
        (serves ?n - node ?i - item)
        (order-placed ?p - patient ?i - item)
        (order-cleared ?p - patient ?i - item)
        (gift-shop ?n - node)
        (bought-gift ?c - courier)
        (critical ?p - patient)
    )

    (:action MOVE
        :parameters (?c - courier ?from - node ?to - node)
        :precondition (and 
                    (road ?from ?to) 
                    (courier-at ?c ?from))
        :effect (and 
                    (courier-at ?c ?to) 
                    (not (courier-at ?c ?from)))
    )

    (:action PICK-UP 
        :parameters (?c - courier ?i - item ?n - node)
        :precondition (and 
                    (courier-at ?c ?n) 
                    (serves ?n ?i) 
                    (not (picked-up ?c ?i)))
        :effect (and (picked-up ?c ?i))
    )

    (:action DELIVER-CRITICAL
        :parameters (?c - courier ?p - patient ?i - item ?n - node)
        :precondition (and 
                    (courier-at ?c ?n) 
                    (patient-at ?p ?n) 
                    (critical ?p) 
                    (order-placed ?p ?i) 
                    (picked-up ?c ?i))
        :effect (and 
                    (order-cleared ?p ?i) 
                    (not (picked-up ?c ?i)))
    
    )

    (:action DELIVER-NORMAL
        :parameters (?c - courier ?p - patient ?i - item ?n - node)
        :precondition (and 
                    (courier-at ?c ?n) 
                    (patient-at ?p ?n) 
                    (not (critical ?p))
                    (order-placed ?p ?i) 
                    (not (order-cleared ?p ?i))
                    (picked-up ?c ?i)
                    (forall (?p2 - patient ?i2 - item) 
                        (imply (critical ?p2) 
                                (imply (order-placed ?p2 ?i2)(order-cleared ?p2 ?i2)))
                    )
                    )
        :effect (and 
                    (order-cleared ?p ?i) 
                    (not (picked-up ?c ?i)))
    )

    (:action BUY-GIFT
        :parameters (?c - courier ?n - node)
        :precondition (and (courier-at ?c ?n) (gift-shop ?n) 
                    (forall (?p - patient ?i - item) 
                        (or (order-cleared ?p ?i) (not (order-placed ?p ?i)))
                    )
                    )
        :effect (and (bought-gift ?c))
    )

)