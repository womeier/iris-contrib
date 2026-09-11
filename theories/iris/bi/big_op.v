From iris.bi Require Import interface big_op.
From iris.proofmode Require Import proofmode.
From iris_contrib Require Import prelude.

Import interface.bi derived_laws.bi derived_laws_later.bi.


Section guarded.

  (** Versions of the big_sep operators that can be used in guarded fixed points. *)
  (* See the [guarded_test] module below for an example. *)
  Fixpoint big_sepL_guarded' {SI : sidx} {PROP : bi} {A} (P : nat → A → PROP) (n : nat) (vs : list A) :=
    match vs with
    | [] => emp
    | v::vr => P n v ∗ big_sepL_guarded' P (S n) vr
    end%I.
  Definition big_sepL_guarded {SI : sidx} {PROP : bi} {A} P vs := @big_sepL_guarded' SI PROP A P 0 vs.
  Local Lemma big_sepL_guarded_eq' SI PROP A P m vs :
    ([∗ list] n ↦v ∈ vs, P (n+m) v) ⊣⊢ @big_sepL_guarded' SI PROP A P m vs.
  Proof.
    induction vs as [|v vs IH] in m|-*; simpl.
    - done.
    - f_equiv. rewrite -IH.
      erewrite (big_opL_ext _ (λ n v, P (n + S m) v)). 1: reflexivity.
      intros * _. f_equiv. lia.
  Qed.
  Lemma big_sepL_guarded_eq SI PROP A P vs :
    ([∗ list] n ↦v ∈ vs, P n v) ⊣⊢ @big_sepL_guarded SI PROP A P vs.
  Proof.
    rewrite /big_sepL_guarded -big_sepL_guarded_eq'.
    erewrite (big_opL_ext (λ n v, P (n+0) v) P). 1: reflexivity.
    intros * _. f_equiv. lia.
  Qed.

End guarded.

Section guarded_test.
  #[warnings="-register-all"]
  Inductive example := C (ls : list example).
  Succeed Fixpoint guarded_works_list {SI : sidx} {PROP : bi} (e : example) : PROP :=
    match e with C ls => big_sepL_guarded (λ n x, ⌜n ≤ 42⌝ ∗ guarded_works_list x)%I ls end.
End guarded_test.

Section list_transformations.
  Context {SI : sidx} {PROP : bi}.

  Lemma big_sepL_replicate_indexed_offset {A B} (l : list B) (y : A) k
      (Φ : nat → A → PROP) :
    ([∗ list] i ↦ _ ∈ l, Φ (k + i) y) ⊣⊢
    ([∗ list] i ↦ x ∈ replicate (length l) y, Φ (k + i) x).
  Proof.
    induction l as [|x l IH] in k |-*; simpl; first done.
    f_equiv. setoid_rewrite Nat.add_succ_r. apply (IH (S k)).
  Qed.

  Lemma big_sepL_replicate_indexed {A B} (l : list B) (y : A)
      (Φ : nat → A → PROP) :
    ([∗ list] i ↦ _ ∈ l, Φ i y) ⊣⊢
    ([∗ list] i ↦ x ∈ replicate (length l) y, Φ i x).
  Proof. apply (big_sepL_replicate_indexed_offset l y 0 Φ). Qed.

  Lemma big_sepL_join_offset {A} (l : list (list A)) k
      (Φ : nat → A → PROP) :
    ([∗ list] i ↦ x ∈ mjoin l, Φ (k + i) x) ⊣⊢
    ([∗ list] i ↦ l' ∈ l,
      [∗ list] j ↦ x ∈ l',
        Φ (k + sum_list (length <$> take i l) + j) x).
  Proof.
    induction l as [|l' l IH] in k |-*; simpl; first done.
    rewrite big_sepL_app Nat.add_0_r.
    setoid_rewrite Nat.add_assoc.
    rewrite (IH (k + length l')). done.
  Qed.

  Lemma big_sepL_join {A} (l : list (list A)) (Φ : nat → A → PROP) :
    ([∗ list] i ↦ x ∈ mjoin l, Φ i x) ⊣⊢
    ([∗ list] i ↦ l' ∈ l,
      [∗ list] j ↦ x ∈ l',
        Φ (sum_list (length <$> take i l) + j) x).
  Proof. apply (big_sepL_join_offset l 0 Φ). Qed.

  Section affine.
  Context `{!BiAffine PROP}.

  Lemma big_sepL_mapM_offset {A B} (f : A → option B) l1 l2 k
      (Φ : nat → B → PROP) :
    mapM f l1 = Some l2 →
    ([∗ list] i ↦ y ∈ l2, Φ (k + i) y) ⊣⊢
    ([∗ list] i ↦ x ∈ l1, ∃ y, ⌜f x = Some y⌝ ∗ Φ (k + i) y).
  Proof.
    intros Hmap.
    induction l1 as [|x l1 IH] in k, l2, Hmap |-*; simpl in Hmap.
    { destruct l2; inversion Hmap. done. }
    apply bind_Some in Hmap as (y & Hxy & Hmap).
    apply bind_Some in Hmap as (l3 & Hmap & [= <-]).
    simpl. setoid_rewrite Nat.add_succ_r.
    rewrite (IH l3 (S k) Hmap).
    iSplit.
    - iIntros "(HΦ & $)". iExists y. by iFrame.
    - iIntros "(Hhead & $)".
      iDestruct "Hhead" as (y') "[Hy' HΦ]".
      iDestruct "Hy'" as %Hy'. simplify_eq. done.
  Qed.

  Lemma big_sepL_mapM {A B} (f : A → option B) l1 l2
      (Φ : nat → B → PROP) :
    mapM f l1 = Some l2 →
    ([∗ list] i ↦ y ∈ l2, Φ i y) ⊣⊢
    ([∗ list] i ↦ x ∈ l1, ∃ y, ⌜f x = Some y⌝ ∗ Φ i y).
  Proof. apply (big_sepL_mapM_offset f l1 l2 0 Φ). Qed.

  Lemma big_sepL_exists_zip_offset {A X} (Φ : nat → A → X → PROP) l k :
    ([∗ list] i ↦ a ∈ l, ∃ x, Φ (k + i) a x) ⊣⊢
    (∃ xl, ⌜length xl = length l⌝ ∗
      [∗ list] i ↦ p ∈ zip l xl, Φ (k + i) p.1 p.2).
  Proof.
    induction l as [|a l IH] in k |-*; simpl.
    { iSplit.
      - iIntros "_". iExists []. done.
      - iIntros "(%xl & Hxl)". destruct xl; simpl; done. }
    iSplit.
    - iIntros "([%x Hx] & Hl)". setoid_rewrite Nat.add_succ_r.
      rewrite (IH (S k)). iDestruct "Hl" as "(%xl & %Hlen & Hl)".
      iExists (x :: xl). simpl. iFrame. iSplitR.
      { iPureIntro. lia. }
      iApply (big_sepL_impl with "Hl").
      iIntros "!>" (? [] ?). setoid_rewrite Nat.add_succ_r. eauto.
    - iIntros "(%xl & %Hlen & Hl)".
      destruct xl as [|x xl]; simpl; first done.
      iDestruct "Hl" as "(Hx & Hl)".
      iSplitL "Hx"; first by iExists x.
      setoid_rewrite Nat.add_succ_r. rewrite (IH (S k)).
      iExists xl. iSplitR.
      { simpl in Hlen. iPureIntro. lia. }
      iApply (big_sepL_impl with "Hl").
      iIntros "!>" (? [] ?). simpl. eauto.
  Qed.

  Lemma big_sepL_exists_zip {A X} (Φ : nat → A → X → PROP) l :
    ([∗ list] i ↦ a ∈ l, ∃ x, Φ i a x) ⊣⊢
    (∃ xl, ⌜length xl = length l⌝ ∗
      [∗ list] i ↦ p ∈ zip l xl, Φ i p.1 p.2).
  Proof. apply (big_sepL_exists_zip_offset Φ l 0). Qed.
  End affine.

  Lemma big_sepL_exists_offset {A X} (Φ : nat → A → X → PROP) l k :
    ([∗ list] i ↦ a ∈ l, ∃ x, Φ (k + i) a x) ⊣⊢
    (∃ xl, [∗ list] i ↦ a; x ∈ l; xl, Φ (k + i) a x).
  Proof.
    induction l as [|a l IH] in k |-*; simpl.
    { iSplit.
      - iIntros "Hemp". iExists []. simpl. iExact "Hemp".
      - iIntros "(%xl & Hxl)". destruct xl; simpl; done. }
    iSplit.
    - iIntros "([%x Hx] & Hl)". setoid_rewrite Nat.add_succ_r.
      rewrite (IH (S k)). iDestruct "Hl" as "(%xl & Hl)".
      iExists (x :: xl). simpl. iSplitL "Hx"; first done.
      setoid_rewrite Nat.add_succ_r. iExact "Hl".
    - iIntros "(%xl & Hl)".
      destruct xl as [|x xl]; simpl; first done.
      iDestruct "Hl" as "(Hx & Hl)".
      iSplitL "Hx"; first by iExists x.
      setoid_rewrite Nat.add_succ_r. rewrite (IH (S k)).
      iExists xl. iExact "Hl".
  Qed.

  Lemma big_sepL_exists {A X} (Φ : nat → A → X → PROP) l :
    ([∗ list] i ↦ a ∈ l, ∃ x, Φ i a x) ⊣⊢
    (∃ xl, [∗ list] i ↦ a; x ∈ l; xl, Φ i a x).
  Proof. apply (big_sepL_exists_offset Φ l 0). Qed.

  Lemma big_sepL_extend_l {A B} (l' : list B) (l : list A)
      (Φ : nat → A → PROP) :
    length l' = length l →
    ([∗ list] i ↦ x ∈ l, Φ i x) ⊢
    [∗ list] i ↦ _; x ∈ l'; l, Φ i x.
  Proof.
    iIntros (Hlen) "Hl". rewrite big_sepL2_const_sepL_r. by iFrame.
  Qed.

  Lemma big_sepL_extend_r {A B} (l' : list B) (l : list A)
      (Φ : nat → A → PROP) :
    length l' = length l →
    ([∗ list] i ↦ x ∈ l, Φ i x) ⊢
    [∗ list] i ↦ x; _ ∈ l; l', Φ i x.
  Proof.
    iIntros (Hlen) "Hl". rewrite big_sepL2_const_sepL_l. by iFrame.
  Qed.

  Lemma big_sepL2_elim_l {A B} (l' : list B) (l : list A)
      (Φ : nat → A → PROP) :
    ([∗ list] i ↦ _; x ∈ l'; l, Φ i x) ⊢
    [∗ list] i ↦ x ∈ l, Φ i x.
  Proof. rewrite big_sepL2_const_sepL_r. apply and_elim_r. Qed.

  Lemma big_sepL2_elim_r {A B} (l' : list B) (l : list A)
      (Φ : nat → A → PROP) :
    ([∗ list] i ↦ x; _ ∈ l; l', Φ i x) ⊢
    [∗ list] i ↦ x ∈ l, Φ i x.
  Proof. rewrite big_sepL2_const_sepL_l. apply and_elim_r. Qed.
End list_transformations.
