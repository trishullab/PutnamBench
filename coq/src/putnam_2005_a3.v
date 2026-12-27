Require Import Reals Coquelicot.Coquelicot. From Coqtail Require Import Cpow.
Theorem putnam_2005_a3
    (csqrt : C -> C)
    (c : nat -> C)
    (n : nat)
    (hn : gt n 0)
    (p : C -> C := fun z : C => sum_n (fun i => c i * z^i) n)
    (g : C -> C := fun z : C => p z / csqrt (z^n))
    (pzeros : forall z : C, p z = 0 -> norm z = 1%R)
    (hc : c n <> 0)
    (hcsqrt : forall z : C, (csqrt z)^2 = z)
    : forall z : C, z <> 0 -> @is_derive C_AbsRing C_NormedModule g z 0 -> norm z = 1%R.
Proof. Admitted.