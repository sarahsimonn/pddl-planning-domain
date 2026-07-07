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
        (bought-gift ?c - courier)
        (madam-dragon-node ?n - node)
    )

    (:functions
        (stamina ?c - courier)
        (road-length ?from - node ?to - node)
        (max-stamina ?c - courier)
    )

    (:action MOVE
        :parameters (?c - courier ?from - node ?to - node)
        :precondition (and 
                    (road ?from ?to) 
                    (courier-at ?c ?from) 
                    (>= (stamina ?c) (road-length ?from ?to)))
        :effect (and 
                    (courier-at ?c ?to) 
                    (not (courier-at ?c ?from)) 
                    (decrease (stamina ?c)(road-length ?from ?to)))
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

    (:action REPLENISH
        :parameters (?c - courier ?n - node)
        :precondition (and 
                    (courier-at ?c ?n) 
                    (madam-dragon-node ?n))
        :effect (and (assign (stamina ?c) (max-stamina ?c)))
    )

)