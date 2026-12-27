From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals exp sequences topology normedtype measure lebesgue_measure lebesgue_integral.
From mathcomp Require Import classical_sets.
Import numFieldNormedType.Exports.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.
Local Open Scope classical_set_scope.

Variable R : realType.
Definition mu := [the measure _ _ of @lebesgue_measure R].
Theorem putnam_1968_b4
    (f : R -> R)
    (hf : continuous f /\ (exists r : R, (fun y : R * R => \int[mu]_(x in [set x : R | -y.1 <= x <= y.2]) f x) @ filter_prod +oo +oo --> r))
    : exists r : R, 
        (fun y : (R * R) * (R * R) => \int[mu]_(x in [set x : R | -y.1.1 <= x <= -(1 / y.1.2)]) f (x - 1 / x)
            + \int[mu]_(x in [set x : R | 1 / y.2.1 <= x <= y.2.2]) f (x - 1 / x)) @ filter_prod (filter_prod +oo +oo) (filter_prod +oo +oo) --> r /\
        (fun y : R * R => \int[mu]_(x in [set x : R | -y.1 <= x <= y.2]) f x) @ filter_prod +oo +oo --> r.
Proof. Admitted.