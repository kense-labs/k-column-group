---- MODULE Contract ----
\* sync: f8a7acd8c977d0570b3e73307740cfd99074dcdb
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f8a7acd
\* anchor accepted: verification/model.k:5@f8a7acd
\* anchor post: verification/model.k:5@f8a7acd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,9,10,11,12}
Observed == {1,2,3,4,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f8a7acd
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
