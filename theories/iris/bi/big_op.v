From iris.bi Require Import interface big_op.
From iris_contrib Require Import prelude.

Import interface.bi derived_laws.bi derived_laws_later.bi.


Section guarded.

  (** Versions of the big_sep operators that can be used in guarded fixed points. *)
  (* See the [guarded_test] module below for an example. *)
  Fixpoint big_sepL_guarded' {PROP : bi} {A} (P : nat → A → PROP) (n : nat) (vs : list A) :=
    match vs with
    | [] => emp
    | v::vr => P n v ∗ big_sepL_guarded' P (S n) vr
    end%I.
  Definition big_sepL_guarded {PROP : bi} {A} P vs := @big_sepL_guarded' PROP A P 0 vs.
  Local Lemma big_sepL_guarded_eq' PROP A P m vs :
    ([∗ list] n ↦v ∈ vs, P (n+m) v) ⊣⊢ @big_sepL_guarded' PROP A P m vs.
  Proof.
    induction vs as [|v vs IH] in m|-*; simpl.
    - done.
    - f_equiv. rewrite -IH.
      erewrite (big_opL_ext _ (λ n v, P (n + S m) v)). 1: reflexivity.
      intros * _. f_equiv. lia.
  Qed.
  Lemma big_sepL_guarded_eq PROP A P vs :
    ([∗ list] n ↦v ∈ vs, P n v) ⊣⊢ @big_sepL_guarded PROP A P vs.
  Proof.
    rewrite /big_sepL_guarded -big_sepL_guarded_eq'.
    erewrite (big_opL_ext (λ n v, P (n+0) v) P). 1: reflexivity.
    intros * _. f_equiv. lia.
  Qed.

End guarded.

Section guarded_test.
  #[warnings="-register-all"]
  Inductive example := C (ls : list example).
  Succeed Fixpoint guarded_works_list {PROP : bi} (e : example) : PROP :=
    match e with C ls => big_sepL_guarded (λ n x, ⌜n ≤ 42⌝ ∗ guarded_works_list x)%I ls end.
End guarded_test.
