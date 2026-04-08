From stdpp Require Export fin_maps fin_map_dom.
From iris_contrib Require Import prelude.

(** ** Transpose nested maps. *)
Definition map_transpose
    (** Outer map properties. *)
    `{∀ A, Empty (M1 A), ∀ A, SingletonM K1 A (M1 A),
        ∀ A, MapFold K1 A (M1 A), Merge M1}
    (** Inner map properties. *)
    `{∀ A, Empty (M2 A), Merge M2, FMap M2}
    {A : Type} : M1 (M2 A) → M2 (M1 A) :=
  map_fold
    (λ (i1 : K1) (m2 : M2 A),
      union_with
        (λ m1 m1', Some (m1 ∪ m1'))
        ((λ x, {[i1:=x]}) <$> m2))
    (∅ : M2 (M1 A)).

(** * Theorems *)

Section map_transpose.
  Context `{FinMap K1 M1, FinMap K2 M2}.
  Implicit Types i : K1.
  Implicit Types j : K2.

  Lemma map_transpose_lookup {A} (m : M1 (M2 A)) i j :
    map_transpose (M1:=M1) (M2:=M2) m !! j ≫= lookup i = m !! i ≫= lookup j.
  Proof.
    revert i j. rewrite /map_transpose.
    induction m as [| i1 m2 m Hnone Hfk IHm] using map_first_key_ind => i j.
    - rewrite map_fold_empty !lookup_empty //.
    - rewrite map_fold_insert_first_key // lookup_union_with.
      rewrite lookup_fmap. destruct (m2 !! j) as [x |] eqn:Hlookupj2; simpl.
      + destruct (map_transpose (M1:=M1) (M2:=M2) m !! j) as [m1 |] eqn:Hlookupjt;
          rewrite Hlookupjt /=; destruct (decide (i1 = i)) as [-> | Hi1].
        * rewrite lookup_insert_eq (lookup_union_Some_l _ _ _ x) // lookup_singleton_eq //.
        * rewrite lookup_insert_ne // lookup_union_r ?lookup_singleton_ne //.
          specialize IHm with i j. rewrite Hlookupjt /= // in IHm.
        * rewrite !lookup_insert_eq/=//.
        * rewrite !lookup_insert_ne/=//.
          specialize IHm with i j.
          rewrite Hlookupjt /= // in IHm.
          rewrite -IHm. apply lookup_empty.
      + rewrite union_with_None_l IHm.
        destruct (decide (i1 = i)) as [-> | Hi1].
        * rewrite lookup_insert_eq /= Hnone Hlookupj2 //.
        * rewrite lookup_insert_ne //.
  Qed.
End map_transpose.

Section map_inj.
  Context `{FinMap K M} {V : Type}.
  Implicit Types (R : relation K) (S : relation V).

  Definition map_inj R S (m : M V) := ∀ k1 k2 v1 v2,
    m !! k1 = Some v1 →
    m !! k2 = Some v2 →
    S v1 v2 →
    R k1 k2.

  Lemma map_inj_empty R S : map_inj R S (∅ : M V).
  Proof. intros ???. rewrite !lookup_empty //. Qed.

  Lemma map_inj_submap R S (m m' : M V) : map_inj R S m' → m ⊆ m' → map_inj R S m.
  Proof.
    intros Hinj Hsubmap k1 k2 v1 v2
      ?%(lookup_weaken _ m')
      ?%(lookup_weaken _ m');
      [by eapply Hinj|done..].
  Qed.

  Lemma map_inj_insert R S (k : K) (v : V) (m : M V)
    `{!Equivalence R} `{!Equivalence S} :
    (∀ k' v', m !! k' = Some v' → S v v' → R k k') →
    map_inj R S m →
    map_inj R S (<[k:=v]>m).
  Proof.
    intros Himg Hinj k1 k2 ?? Hlookupk1 Hlookupk2.
    destruct ((decide (k = k1)), (decide (k = k2))) as [[<-|?] [<-|?]].
    - done.
    - rewrite lookup_insert_eq in Hlookupk1. inversion Hlookupk1. subst.
      rewrite lookup_insert_ne // in Hlookupk2.
      by apply Himg.
    - rewrite lookup_insert_eq in Hlookupk2. inversion Hlookupk2. subst.
      rewrite lookup_insert_ne // in Hlookupk1.
      intros ?%symmetry.
      by eapply symmetry, Himg.
    - rewrite lookup_insert_ne // in Hlookupk1.
      rewrite lookup_insert_ne // in Hlookupk2.
      by eapply Hinj.
  Qed.

  Lemma map_inj_insert_not_img R S (k : K) (v : V) (m : M V)
    `{!Equivalence R} `{!Equivalence S} `{SemiSet V C} :
    set_Forall (λ v', ¬ S v v') (map_img (SA:=C) m) →
    map_inj R S m →
    map_inj R S (<[k:=v]>m).
  Proof.
    intros Hnotin. apply map_inj_insert; [done..|].
    intros ?? ?%(elem_of_map_img_2 (SA:=C)) ?.
    set_solver.
  Qed.

  Lemma map_inj_lookup_unique R S (k : K) (v : V) (m : M V) :
    map_inj R S m →
    m !! k = Some v →
    (∀ k' v', m !! k' = Some v' → ¬ R k k') →
    (∀ k' v', m !! k' = Some v' → ¬ S v v').
  Proof.
    intros Hinj Hlookup Hdom k' v' Hlookup' HS.
    apply (Hdom k' v' Hlookup').
    by apply (Hinj _ _ v v').
  Qed.
End map_inj.

Section map_inj_dom.
  Context `{FinMapDom K M CK} {V : Type}.
  Implicit Types (R : relation K) (S : relation V).

  Lemma map_inj_lookup_unique_dom_img R S (k : K) (v : V) (m : M V)
    `{SemiSet V C} :
    map_inj R S m →
    m !! k = Some v →
    set_Forall (λ k', ¬ R k k') (dom m) →
    set_Forall (λ v', ¬ S v v') (map_img (SA:=C) m).
  Proof.
    intros Hing Hlookup Hdom v' [? Hlookup']%elem_of_map_img.
    eapply map_inj_lookup_unique; [done..| |done].
    intros ?? ?%(elem_of_dom_2). set_solver.
  Qed.
End map_inj_dom.
