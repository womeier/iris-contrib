From stdpp Require Import prelude ssreflect fin_maps fin_map_dom gmultiset.
From iris.prelude Require Import options.

Section gmap_codom.
Context {K : Type}.
Context `{Countable V}.

Context `{FinMap K M}.

Definition gmap_codom (m : (M V)) : gmultiset V :=
  map_fold (λ _ v r, {[+ v +]} ⊎ r) ∅ m.

Lemma gmap_codom_elem_of v m :
  (∃ k, m !! k = Some v) ↔ v ∈ gmap_codom m.
Proof using Type*.
  rewrite /gmap_codom.
  induction m as [|k' v' m HNone Hfk IH] using map_first_key_ind.
  { rewrite map_fold_empty. split.
    * intros [? []%lookup_empty_Some].
    * intros ?. exfalso. multiset_solver. }
  rewrite map_fold_insert_first_key //. split.
  - intros [k [(->&->)|(Hne&Hk)]%lookup_insert_Some];  eapply gmultiset_elem_of_disj_union.
    + left. eapply gmultiset_elem_of_singleton. done.
    + right. eapply IH. eexists. done.
  - intros [<-%gmultiset_elem_of_singleton|Hk]%gmultiset_elem_of_disj_union.
    + eexists. erewrite lookup_insert. done.
    + eapply IH in Hk as [k Hk]. exists k. rewrite lookup_insert_ne //.
      intros ->. congruence.
Qed.

Lemma gmap_codom_size m : size (gmap_codom m) = size m.
Proof using Type*.
  rewrite /gmap_codom.
  induction m as [|k' v' m HNone Hfk IH] using map_first_key_ind.
  { rewrite map_fold_empty map_size_empty //. }
  rewrite map_fold_insert_first_key //.
  rewrite gmultiset_size_disj_union gmultiset_size_singleton IH.
  rewrite map_size_insert_None. 2: done. lia.
Qed.

Lemma gmap_codom_singleton_inv m v :
  gmap_codom m = {[+ v +]} → ∃ k, m = {[ k := v ]}.
Proof using Type*.
  intros Hcodom.
  assert (size m = 1) as Hsize.
  1: rewrite -gmap_codom_size Hcodom gmultiset_size_singleton //.
  destruct (map_choose_or_empty m) as [(k&v'&Hkv')| ->].
  2: rewrite map_size_empty // in Hsize.
  assert (v = v') as <-.
  { symmetry. eapply gmultiset_elem_of_singleton. rewrite -Hcodom.
    eapply gmap_codom_elem_of. by eexists. }
  exists k. eapply map_eq_iff. intros k'.
  destruct (decide (k = k')) as [<-|Hne].
  1: rewrite lookup_singleton //.
  rewrite lookup_singleton_ne. 2: done.
  destruct (m !! k') as [?|] eqn:Hk'. 2: done.
  rewrite -(lookup_delete_ne m k) in Hk'. 2: done.
  opose proof (map_size_delete_Some k m _) as Hsz0.
  1: by eexists.
  rewrite Hsize /= in Hsz0.
  eapply map_size_ne_0_lookup_2 in Hsz0; first done.
  by eexists.
Qed.
Lemma gmap_codom_singleton k v :
  gmap_codom {[ k := v ]} = {[+ v +]}.
Proof using Type*.
  rewrite /gmap_codom map_fold_singleton.
  by eapply gmultiset_disj_union_right_id.
Qed.

Lemma gmap_codom_empty_iff m :
  gmap_codom m = ∅ ↔ m = ∅.
Proof using Type*.
  split; last first.
  { intros ->. rewrite /gmap_codom map_fold_empty //. }
  intros Hm.
  eapply map_size_empty_iff.
  rewrite -gmap_codom_size Hm //.
Qed.

Lemma gmap_codom_delete m k v :
  m !! k = Some v →
  gmap_codom (delete k m) = gmap_codom m ∖ {[+ v +]}.
Proof using Type*.
  intros Hkv. rewrite /gmap_codom /=.
  induction m as [|k' v' m HNone Hfk IH] using map_first_key_ind.
  1: exfalso; eapply lookup_empty_Some in Hkv; done.
  destruct (decide (k = k')) as [<-|Hne].
  - rewrite delete_insert //. rewrite map_fold_insert_first_key //.
    rewrite lookup_insert in Hkv. injection Hkv as ->.
    multiset_solver.
  - rewrite delete_insert_ne. 2: done.
    rewrite (map_fold_insert_first_key _ _ m). 2-3: done.
    rewrite lookup_insert_ne in Hkv. 2: done.
    rewrite !map_fold_insert_L.
    + rewrite IH //. eapply gmultiset_eq.
      intros x. rewrite multiplicity_disj_union !multiplicity_difference multiplicity_disj_union.
      assert (∃ k, m !! k = Some v) as He%gmap_codom_elem_of by by eexists.
      rewrite !multiplicity_singleton'.
      repeat destruct decide; subst. all: try lia.
      rewrite -Nat.le_add_sub. 1: lia.
      multiset_solver.
    + intros k1 k2 v1 v2 ????. multiset_solver.
    + rewrite lookup_delete_ne //.
Qed.

Lemma gmap_codom_insert_fresh m k v2 :
  m !! k = None →
  gmap_codom (<[ k := v2]> m) = {[+ v2 +]} ⊎ (gmap_codom m).
Proof using Type*.
  intros Hin.
  rewrite /gmap_codom map_fold_insert_L.
  2: intros ????????; multiset_solver.
  2: done.
  done.
Qed.

Lemma gmap_codom_insert_override m k v1 v2 :
  m !! k = Some v1 →
  gmap_codom (<[ k := v2]> m) = {[+ v2 +]} ⊎ (gmap_codom m ∖ {[+ v1 +]}).
Proof using Type*.
  intros Hin.
  rewrite -insert_delete_insert gmap_codom_insert_fresh.
  2: eapply lookup_delete.
  erewrite gmap_codom_delete. 2: done. done.
Qed.

End gmap_codom.