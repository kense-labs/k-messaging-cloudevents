---- MODULE Contract ----
\* sync: d9cc8ca442a309083cc04ff4c782d8f5f665c57c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d9cc8ca
\* anchor accepted: verification/model.k:5@d9cc8ca
\* anchor post: verification/model.k:5@d9cc8ca
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2}
Observed == {1,2}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d9cc8ca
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
