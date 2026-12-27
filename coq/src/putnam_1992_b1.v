Require Import Nat Ensembles Finite_sets Reals Coquelicot.Coquelicot.
Open Scope R.
Definition putnam_1992_b1_solution (n: nat) := sub (mul 2 n) 3.
Theorem putnam_1992_b1
    (n : nat)
    (nge2 : ge n 2)
    (A : Ensemble R -> Ensemble R := fun E : Ensemble R => fun x : R => exists a b : R, E a /\ E b /\ a <> b /\ (a + b) / 2 = x)
    : (exists E : Ensemble R, cardinal R E n /\ cardinal R (A E) (putnam_1992_b1_solution n)) /\
      (forall E : Ensemble R, cardinal R E n -> exists m : nat, le (putnam_1992_b1_solution n) m /\ cardinal R (A E) m).
Proof. Admitted.
