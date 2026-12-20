---- MODULE Contract ----
\* sync: a7beabb6555e6c88c1789f5a69da28bbfaee232f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a7beabb
\* anchor accepted: verification/model.k:5@a7beabb
\* anchor post: verification/model.k:5@a7beabb
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2}
Observed == {1,2}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a7beabb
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
