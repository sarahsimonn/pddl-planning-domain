(define (domain flying-doctor)
    (:requirements :adl :fluents)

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
        (princess-node ?n - node)
        (bought-gift ?c - courier)
        (gift-delivered ?c - courier)
    )

    (:functions
        (no-of-gifts-delivered)
    )

    (:action MOVE
        :parameters (?c - courier ?from - node ?to - node)
        :precondition (and 
                    (road ?from ?to) 
                    (courier-at ?c ?from) 
                    (not (exists (?c2 - courier) (and (courier-at ?c2 ?to)(not (= ?c ?c2))))))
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

    (:action DELIVER
        :parameters (?c - courier ?p - patient ?i - item ?n - node)
        :precondition (and 
                    (courier-at ?c ?n) 
                    (patient-at ?p ?n) 
                    (order-placed ?p ?i) 
                    (picked-up ?c ?i) 
                    (not (order-cleared ?p ?i)))
        :effect (and 
                    (order-cleared ?p ?i) 
                    (not (picked-up ?c ?i)))
    )

    (:action BUY-GIFT
        :parameters (?c - courier ?n - node)
        :precondition (and 
                    (courier-at ?c ?n) 
                    (gift-shop ?n) 
                    (forall (?p - patient ?i - item) 
                        (or (order-cleared ?p ?i) (not (order-placed ?p ?i)))
                    )
                    )
        :effect (and (bought-gift ?c))
    )

    (:action HANDOVER-GIFT
        :parameters (?c - courier ?n - node)
        :precondition (and 
                    (bought-gift ?c) 
                    (not (gift-delivered ?c)) 
                    (courier-at ?c ?n) 
                    (princess-node ?n)
                    (or 
                        (and (= ?c zog) (= (no-of-gifts-delivered) 0))
                        (and (= ?c gadabout) (= (no-of-gifts-delivered) 1)))
                    )
        :effect (and 
                    (gift-delivered ?c) 
                    (increase (no-of-gifts-delivered) 1))
    )

)