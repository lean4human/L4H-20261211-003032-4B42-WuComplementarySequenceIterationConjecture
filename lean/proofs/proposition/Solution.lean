import Target

open Filter

-- Only the first three values matter for the two updates at index one.
def Wu.seq (i : ℕ) : ℕ := if i < 3 then i + 1 else 2 * (i + 1)^3

theorem Wu.inc : StrictMono Wu.seq := by
  apply strictMono_nat_of_lt_succ
  intro i
  unfold Wu.seq
  split_ifs with h h' h'
  · omega
  · have : i = 2 := by omega
    subst i
    decide
  · omega
  · gcongr
    omega

def Wu.good (m : ℕ) : Prop := m ∉ Set.range Wu.seq

theorem Wu.first (x : ℕ) (hx : 0 < x) (h : x ≤ 3) : ¬ Wu.good x := by
  intro hg
  apply hg
  exact ⟨x-1, by simp [Wu.seq, show x-1 < 3 by omega, Nat.sub_add_cancel hx]⟩

theorem Wu.other : {x : ℕ | 0 < x ∧ ¬ Wu.good x} = Set.range Wu.seq := by
  ext x
  simp only [Set.mem_ofPred_eq, Wu.good, not_not, and_iff_right_iff_imp]
  rintro ⟨i,rfl⟩
  unfold Wu.seq
  split <;> positivity

theorem Wu.many : {x : ℕ | 0 < x ∧ Wu.good x}.Infinite := by
  have hi : StrictMono (fun n : ℕ => 2*n+5) := by
    intro a b h
    change 2*a+5 < 2*b+5
    omega
  apply (Set.infinite_range_of_injective hi.injective).mono
  rintro _ ⟨n,rfl⟩
  change 0 < 2*n+5 ∧ Wu.good (2*n+5)
  refine ⟨by omega, ?_⟩
  rintro ⟨i,e⟩
  unfold Wu.seq at e
  split at e <;> omega

theorem Wu.growth :
    Tendsto (fun m : ℕ => (Nat.nth (Set.range Wu.seq) (m-1) : ℝ) /
      (m : ℝ) ^ (1 + 1 / (1 : ℝ))) atTop atTop := by
  have hi : (Set.range Wu.seq).Infinite := Set.infinite_range_of_injective Wu.inc.injective
  have en (j : ℕ) : Nat.nth (Set.range Wu.seq) j = Wu.seq j := by
    symm
    apply Nat.eq_nth_of_strictMonoOn_of_mapsTo_of_surjOn Wu.seq
    · rintro _ ⟨i,rfl⟩
      exact ⟨i, fun h => (hi h).elim, rfl⟩
    · exact fun i _ => ⟨i,rfl⟩
    · exact Wu.inc.strictMonoOn _
    · exact fun h => (hi h).elim
  apply tendsto_atTop_mono' atTop _ tendsto_natCast_atTop_atTop
  filter_upwards [eventually_ge_atTop 4] with m hm
  rw [en, Wu.seq, if_neg (show ¬ m-1 < 3 by omega), Nat.sub_add_cancel (by omega)]
  norm_num
  have hp : 0 < (m : ℝ) := by exact_mod_cast (show 0 < m by omega)
  apply (le_div_iff₀ (by positivity)).mpr
  nlinarith [pow_pos hp 3]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hi : {x : ℕ | 0 < x ∧ ¬ Wu.good x}.Infinite := by
    rw [Wu.other]
    exact Set.infinite_range_of_injective Wu.inc.injective
  have he := h Wu.good Wu.many hi 1 le_rfl (by rw [Wu.other]; simpa only [Nat.cast_one] using Wu.growth) 1 le_rfl
  let c := fun x : ℕ => Set.ncard {m : ℕ | 0 < m ∧ m ≤ x ∧ ¬ Wu.good m}
  have hc (x : ℕ) (hx : x ≤ 2) : c x = x := by
    have eq : {m : ℕ | 0 < m ∧ m ≤ x ∧ ¬ Wu.good m} = Set.Ioc 0 x := by
      ext m
      exact ⟨fun h => ⟨h.1,h.2.1⟩, fun h => ⟨h.1,h.2,Wu.first m h.1 (h.2.trans (hx.trans (by decide)))⟩⟩
    unfold c
    rw [eq, ← Finset.coe_Ioc, Set.ncard_coe_finset, Nat.card_Ioc]
    simp
  change 1 + c (1 + c 1) = Nat.nth {x : ℕ | 0 < x ∧ Wu.good x} 0 at he
  rw [hc 1 (by decide), hc 2 (by decide)] at he
  have hm := Nat.nth_mem_of_infinite (p := {x : ℕ | 0 < x ∧ Wu.good x}) Wu.many 0
  rw [← he] at hm
  exact Wu.first 3 (by decide) le_rfl hm.2
