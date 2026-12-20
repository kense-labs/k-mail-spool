---- MODULE Contract ----
\* sync: 37a016f6fed6b4169bba70e5639eb8c564be7b5c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@37a016f
\* anchor accepted: verification/model.k:5@37a016f
\* anchor post: verification/model.k:5@37a016f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,5}
Observed == {1,2,3,5}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@37a016f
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
