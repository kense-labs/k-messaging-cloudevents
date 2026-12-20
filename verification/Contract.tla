---- MODULE Contract ----
\* sync: 8aeed4e9f2c436f2c430a69965f4fc2eb57d8208
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8aeed4e
\* anchor accepted: verification/model.k:5@8aeed4e
\* anchor post: verification/model.k:5@8aeed4e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2}
Observed == {1,2}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8aeed4e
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
