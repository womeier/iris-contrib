From stdpp Require Export fin_maps.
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
        * rewrite lookup_insert (lookup_union_Some_l _ _ _ x) // lookup_singleton //.
        * rewrite lookup_insert_ne // lookup_union_r ?lookup_singleton_ne //.
          specialize IHm with i j. rewrite Hlookupjt /= // in IHm.
        * rewrite lookup_insert lookup_singleton //.
        * rewrite lookup_insert_ne // lookup_singleton_ne //.
          specialize IHm with i j. rewrite Hlookupjt /= // in IHm.
      + rewrite union_with_None_l IHm.
        destruct (decide (i1 = i)) as [-> | Hi1].
        * rewrite lookup_insert /= Hnone Hlookupj2 //.
        * rewrite lookup_insert_ne //.
  Qed.
End map_transpose.
