Require Import Reals Coquelicot.Coquelicot.
Definition putnam_2020_a3_solution := False.
Theorem putnam_2020_a3 
    (a : nat -> R := fix a (n: nat) := 
        match n with
        | O => PI / 2
        | S n' => sin (a n')
    end)
    : ex_finite_lim_seq (fun n => sum_n_m (fun k => (a k) ^ 2) 1 n) <-> putnam_2020_a3_solution.
Proof. Admitted.
