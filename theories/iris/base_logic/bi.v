From iris.bi Require Export derived_connectives extensions
  updates internal_eq plainly lib.cmra.
From iris.base_logic Require Export upred.
From iris.prelude Require Import options.

From iris.base_logic Require Import bi.

Import uPred_primitive.

Locate uPred_ownM.

(* Like pure_soundness, but the left-hand side of the entailment can have arbitrary (valid) ownership. *)
Lemma ownM_soundness {M : ucmra} {n} {a : M} {φ} (Hv : ✓{n} a) : uPred_entails (uPred_ownM a) (uPred_pure φ) → φ.
Proof.
  unseal; intros [H].
  apply (H n a Hv).
  eexists ε.
  rewrite ucmra_unit_right_id.
  done.
Qed.


(* Like later_soundness, but the left-hand side of the entailment can have arbitrary (valid) ownership. *)
Lemma ownM_later_soundness {M : ucmra} {a : M} (Hv : ✓ a) (P : uPred M) :
  uPred_entails (uPred_ownM a) (uPred_later P) → uPred_entails (uPred_ownM a) P.
Proof.
  intros [HP]; constructor; unseal; intros n x Hx [a' H].
  eapply (@uPred_mono _ _ n); [ | by exists a'; eapply H | done ].
  have Hv' : ✓{S n} a by apply (cmra_valid_validN a).
  have Hown_succ : uPred_holds (uPred_ownM a) (S n) a.
  { unseal. eexists ε; by rewrite ucmra_unit_right_id. }
  specialize (HP (S n) a Hv' Hown_succ).
  revert HP; unseal. done.
Qed.

Lemma later_bupd_comm_plain {M : ucmra} (P : uPred M) `{!Plain P} :
  uPred_entails (uPred_later $ uPred_bupd P) (uPred_bupd $ uPred_later P).
Proof.
  eapply transitivity; [by eapply later_mono, bupd_mono, plain|].
  eapply transitivity; [|by eapply bupd_mono, later_mono, plainly_elim, derived_laws.bi.bi_affine_absorbing].
  unseal; constructor; intros n x Hx H k yf Hkn Hx'.
  eexists _.
  constructor; [by eapply Hx' |].
  destruct n as [|n''].
  { replace k with 0; last by symmetry; apply Nat.le_0_r.
    by rewrite /upred.uPred_later_def /uPred_holds. }
  rewrite /upred.uPred_later_def /uPred_holds //= in H.
  destruct k as [|k'].
  { by rewrite /upred.uPred_later_def /uPred_holds. }
  destruct (H k' yf (le_S_n _ _ Hkn) (cmra_validN_S _ _ Hx')) as [z [? Hz]].
  revert Hz.
  rewrite /upred.uPred_later_def /uPred_holds /plainly /bi_plainly_plainly //=.
  unseal.
  done.
Qed.
