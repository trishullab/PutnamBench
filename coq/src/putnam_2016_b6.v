Require Import List Reals Coquelicot.Hierarchy Coquelicot.Series. 
Definition putnam_2016_b6_solution := 1.
Theorem putnam_2016_b6
    (a : nat -> nat -> R := fun k n => 1/((INR k+1)*(2^n)+1))
    : (forall k : nat, ex_series (a k)) /\ is_series (fun k => (-1)^k/(INR k+1) * Series (a k)) putnam_2016_b6_solution.
Proof. Admitted.
