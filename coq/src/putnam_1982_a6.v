Require Import Nat Reals Coquelicot.Coquelicot.
Open Scope R.
Definition putnam_1982_a6_solution := False.
Theorem putnam_1982_a6
    : (forall (a: nat -> R) (f: nat -> nat),
    (exists f', forall x, f' (f x) = x /\ f (f' x) = x) ->
    (forall (i j: nat), lt i j -> Rabs (a i) > Rabs (a j)) ->
    is_lim_seq (fun i => Rabs (INR (f i) - INR i) * Rabs (a i)) 0 ->
    is_series a 1 ->
    is_series (fun i => a (f i)) 1) <-> putnam_1982_a6_solution.
Proof. Admitted.
