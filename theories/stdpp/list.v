From stdpp Require Import list.
From iris_contrib Require Import prelude.

Lemma drop_last {A} (l : list A) (x : A) :
  last l = Some x → drop (length l - 1) l = [x].
Proof.
  move=> Hlast. apply last_Some in Hlast as [prefix Hl].
  rewrite Hl length_app /=.
  have -> : length prefix + 1 - 1 = length prefix by lia.
  by rewrite drop_app_length.
Qed.

Lemma list_max_insert (l : list nat) i n :
  list_max (<[i := n]> l) ≤ Nat.max n (list_max l).
Proof.
  induction l as [ | a l IH] in i |-*; simpl.
  - lia.
  - destruct i as [ | i]; simpl; first lia.
    specialize (IH i). lia.
Qed.

Lemma list_max_le_lookup l i (m n : nat) :
  l !! i = Some m →
  n ≤ m →
  n ≤ list_max l.
Proof.
  induction l as [ | k l IH] in i |-*; simpl; first done.
  destruct i as [ | i]; simpl.
  - intros [= ->]. lia.
  - intros Ha ?. eapply IH in Ha; lia.
Qed.

Lemma sum_list_with_mono {A} (l : list A) f1 f2 :
  (∀ x, x ∈ l → f1 x ≤ f2 x) →
  sum_list_with f1 l ≤ sum_list_with f2 l.
Proof.
  induction l as [|x l IH]; move=> Hmono; simpl; first lia.
  apply: Nat.add_le_mono.
  - apply: Hmono. by left.
  - apply: IH => y Hy. apply: Hmono. by right.
Qed.

Lemma sum_list_with_const {A} (l : list A) f k :
  (∀ x, x ∈ l → f x = k) →
  sum_list_with f l = k * length l.
Proof.
  induction l as [|x l IH]; move=> Hconst; simpl; first lia.
  rewrite (Hconst x); last by left.
  rewrite IH; first lia.
  move=> y Hy. apply: Hconst. by right.
Qed.

Lemma sum_list_with_eq {A} (l : list A) f1 f2 :
  (∀ x, x ∈ l → f1 x = f2 x) →
  sum_list_with f1 l = sum_list_with f2 l.
Proof.
  induction l as [|x l IH]; move=> Heq; simpl; first done.
  f_equal.
  - apply: Heq. by left.
  - apply: IH => y Hy. apply: Heq. by right.
Qed.

Lemma list_lookup_omap_Some {A B} (l : list A) (f : A → option B) x y i :
  l !! i = Some x →
  f x = Some y →
  ∃ j, omap f l !! j = Some y.
Proof.
  induction l as [ | h l IH] in i |-*; simpl; first done.
  destruct i as [ | i]; simpl.
  - intros [= ->] -> => /=.
    by exists 0.
  - intros Hlook Ha. destruct (IH _ Hlook Ha) as (j & Hlook').
    destruct (f h) as [Hx | ].
    + exists (S j). naive_solver.
    + naive_solver.
Qed.

Section Forall.
  (** Recursive version of Forall, to make it computational and eligible for recursive definitions. *)
  Context {X} (P : X → Prop).
  Fixpoint Forall_cb (l : list X) :=
    match l with
    | [] => True
    | x :: l => P x ∧ Forall_cb l
    end.

  Lemma Forall_Forall_cb l :
    Forall P l ↔ Forall_cb l.
  Proof.
    induction l as [ | x l IH].
    - naive_solver.
    - simpl. split; last naive_solver. inversion 1; naive_solver.
  Qed.
End Forall.

Lemma Forall_iff_strong {A} (P Q : A → Prop) (l : list A) :
  (∀ x, x ∈ l → P x ↔ Q x) →
  Forall P l ↔ Forall Q l.
Proof.
  intros Hequiv. induction l as [ | x l IH]; simpl; first done.
  split; inversion 1; subst; (constructor; [ apply Hequiv; [ apply elem_of_cons | ] | apply IH]); eauto.
  all: intros; apply Hequiv; apply elem_of_cons; eauto.
Qed.

Lemma Forall_impl_strong {A} (P Q : A → Prop) (l : list A) :
  (∀ x, x ∈ l → P x → Q x) →
  Forall P l → Forall Q l.
Proof.
  intros Himpl. induction l as [ | x l IH]; simpl; first done.
  inversion 1; subst; (constructor; [ apply Himpl; [ apply elem_of_cons | ] | apply IH]); eauto.
  intros; apply Himpl; [apply elem_of_cons | ]; eauto.
Qed.

Lemma Forall_elem_of_iff {X} (P : X → Prop) l :
  Forall P l ↔ ∀ x, x ∈ l → P x.
Proof.
  rewrite Forall_lookup.
  split.
  - intros ? ? (i & Hel)%list_elem_of_lookup_1. eauto.
  - intros Hel i x Hlook%list_elem_of_lookup_2. eauto.
Qed.

Lemma Forall2_eq {A} (l1 l2 : list A) :
  Forall2 eq l1 l2 → l1 = l2.
Proof.
  induction l1 as [ | x1 l1 IH] in l2 |-*; simpl.
  { intros ->%Forall2_nil_inv_l. done. }
  intros (y1 & l2' & -> & Hf & ->)%Forall2_cons_inv_l.
  f_equiv. by apply IH.
Qed.

Lemma zip_flip {A B} (l1 : list A) (l2 : list B) :
  zip l1 l2 = (λ '(x1, x2), (x2, x1)) <$> zip l2 l1.
Proof.
  induction l1 as [ | x1 l1 IH] in l2 |-*; simpl.
  { destruct l2; done. }
  destruct l2 as [ | x2 l2]; first done.
  simpl. f_equiv. apply IH.
Qed.

Lemma zip_assoc_r {A B C} (l1 : list A) (l2 : list B) (l3 : list C) :
  zip l1 (zip l2 l3) = (λ '((x, y), z), (x, (y, z))) <$> zip (zip l1 l2) l3.
Proof.
  induction l1 as [ | x l1 IH] in l2, l3 |-*; simpl; first done.
  destruct l2 as [ | y l2]; first done.
  destruct l3 as [ | z l3]; first done.
  simpl. f_equiv. apply IH.
Qed.

Lemma zip_assoc_l {A B C} (l1 : list A) (l2 : list B) (l3 : list C) :
  zip (zip l1 l2) l3 = (λ '(x, (y, z)), ((x, y), z)) <$> zip l1 (zip l2 l3).
Proof.
  induction l1 as [ | x l1 IH] in l2, l3 |-*; simpl; first done.
  destruct l2 as [ | y l2]; first done.
  destruct l3 as [ | z l3]; first done.
  simpl. f_equiv. apply IH.
Qed.

Lemma zip_fmap_l {A B C} (l1 : list A) (l2 : list B) (f : A → C) :
  zip (f <$> l1) l2 = (λ x : A * B, (f x.1, x.2)) <$> (zip l1 l2).
Proof.
  induction l1 as [ | a l1 IH] in l2 |-*; destruct l2 as [ | l2]; simpl; [done.. | ].
  f_equiv. apply IH.
Qed.

Lemma zip_fmap_r {A B C} (l1 : list A) (l2 : list B) (f : B → C) :
  zip l1 (f <$> l2) = (λ x : A * B, (x.1, f x.2)) <$> (zip l1 l2).
Proof.
  induction l1 as [ | a l1 IH] in l2 |-*; destruct l2 as [ | l2]; simpl; [done.. | ].
  f_equiv. apply IH.
Qed.

Lemma zip_app {A B} (l1 l2 : list A) (l1' l2' : list B) :
  length l1 = length l1' →
  zip (l1 ++ l2) (l1' ++ l2') = zip l1 l1' ++ zip l2 l2'.
Proof.
  intros Hlen. induction l1 as [ | h1 l1 IH] in l1', Hlen |-*; simpl.
  { destruct l1'; done. }
  destruct l1' as [ | h1' l1']; first done.
  simpl. f_equiv. apply IH. simpl in *; lia.
Qed.

Lemma map_fmap {A B} (f : A → B) (l : list A) :
  f <$> l = map f l.
Proof. done. Qed.

Lemma elem_of_cons_dec {A} `{!EqDecision A} (l : list A) (x y : A) :
  x ∈ y :: l ↔ x = y ∨ x ≠ y ∧ x ∈ l.
Proof.
  rewrite elem_of_cons. destruct (decide (x = y)) as [<- | ?]; naive_solver.
Qed.

Lemma list_subseteq_mjoin {A} (l : list (list A)) (x : list A) :
  x ∈ l → x ⊆ mjoin l.
Proof.
  induction l as [ | y l' IH] in x |-*; simpl.
  - intros []%elem_of_nil.
  - intros [ -> | Hel]%elem_of_cons.
    + set_solver.
    + apply IH in Hel. set_solver.
Qed.

Lemma list_difference_app_r `{!EqDecision A} (l k1 k2 : list A) :
  list_difference l (k1 ++ k2) =
    list_difference (list_difference l k1) k2.
Proof.
  induction l as [|x l IH] in k1, k2 |-*; simpl; first done.
  case_decide.
  - case_decide; simpl; first by rewrite IH.
    case_decide; simpl; first by rewrite IH.
    set_solver.
  - case_decide; simpl; first set_solver.
    case_decide; simpl; first set_solver.
    by rewrite IH.
Qed.

Lemma list_difference_singleton_not_elem `{!EqDecision A} (x : A) l :
  x ∉ l →
  list_difference l [x] = l.
Proof.
  induction l as [|y l IH]; simpl; first done.
  rewrite not_elem_of_cons. intros [Hxy Hx].
  destruct (decide_rel (∈) y [x]) as [Hy|Hy].
  - set_solver.
  - simpl. f_equal. by apply IH.
Qed.

Lemma list_omap_compose {A B C} (f : A → option B) (g : B → option C)
    (l : list A) :
  omap g (omap f l) = omap (mbind g ∘ f) l.
Proof.
  induction l as [|x l IH]; simpl; first done.
  destruct (f x) as [y|]; simpl; last exact IH.
  destruct (g y); simpl; first by f_equiv.
  exact IH.
Qed.

Lemma suffix_app_inv_r {A} (l1 l2 l3 : list A) :
  length l1 ≤ length l3 →
  l1 `suffix_of` l2 ++ l3 →
  l1 `suffix_of` l3.
Proof.
  intros Hlen (l4 & Hsuffix).
  apply app_eq_inv in Hsuffix as [(l5 & -> & ->)|(l5 & -> & ->)].
  - rewrite length_app in Hlen. destruct l5; first done. simpl in Hlen. lia.
  - by apply suffix_app_r.
Qed.
