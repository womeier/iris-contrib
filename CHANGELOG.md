This changelog will document all additions, modifications or deletions.

Each entry should be in the following format: `YYYY-MM-DD: <Action>, by <contribution>`.

Actions should take one be of the following forms:
 - `Add <lemma name> to <module name>`;
 - `Delete <lemma name> from <module name>`;
 - `Move <lemma name> from <module name> to <new module name>`, or;
 - `Rename <lemma name> to <new lemma name>`.

With each new release of Iris, a new chapter will be created, allowing one to find oneself.


## Iris master

- 2026-10-07: Add `drop_last`, `sum_list_with_mono`,
  `sum_list_with_const`, and `sum_list_with_eq` to `stdpp/list.v`,
  by Kimaya Bedarkar.

- 2026-07-20: Add `list_difference_app_r`,
  `list_difference_singleton_not_elem`, `list_omap_compose`, and
  `suffix_app_inv_r` to `stdpp/list.v`, by Kimaya Bedarkar.

- 2026-07-20: Add `big_sepL_replicate_indexed_offset`,
  `big_sepL_replicate_indexed`, `big_sepL_join_offset`, `big_sepL_join`,
  `big_sepL_mapM_offset`, `big_sepL_mapM`, `big_sepL_exists_zip_offset`,
  `big_sepL_exists_zip`, `big_sepL_exists_offset`, `big_sepL_exists`,
  `big_sepL_extend_l`, `big_sepL_extend_r`, `big_sepL2_elim_l`, and
  `big_sepL2_elim_r` to `iris/bi/big_op.v`, by Kimaya Bedarkar.

- 2026-01-08: Add a multiset codomain operator `gmap_codom` for `FinMap`s and prove some
    theories about it, by Johannes Hostert.

- 2025-07-04: Add `map_inj`, `map_inj_empty`, `map_inj_submap`,
  `map_inj_insert`, `map_inj_insert_not_img`, `map_inj_lookup_unique`,
  `map_inj_lookup_unique_dom_img` to `stddp/fin_maps.v`, by Isaac van Bakel.

- 2025-07-02: Add a `map_transpose` operation on finite maps along 
  with `map_transpose_lookup`, by Rudy Peterson.

- 2025-06-10: Add `big_sepL_guarded'` and `big_sepL_guarded_eq` to
  `iris/bi/big_op.v` by Johannes Hostert

- 2025-06-05: Add `list_max_insert`, `list_max_le_lookup`,
  `list_lookup_omap_Some`, `Forall_Forall_cb`, `Forall_iff_strong`,
  `Forall_impl_strong`, `Forall_elem_of_iff`, `Forall2_eq`, `zip_flip`,
  `zip_assoc_r`, `zip_assoc_l`, `zip_fmap_l`, `zip_fmap_r`, `zip_app`,
  `map_fmap`, `elem_of_cons_dec` and `list_subseteq_mjoin` to `stdpp/list.v`, by
  Lennard Gäher.
