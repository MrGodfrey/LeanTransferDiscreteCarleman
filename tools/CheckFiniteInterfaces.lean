import Carleman

/-! Each original theorem accepts every concrete enumeration. Its new counterpart accepts
a proof of finiteness, except for the pointwise tensor bound, which works for arbitrary
index types. The checks compare the full inferred types, including universes and the order
of all hypotheses, constants and quantifiers. -/

open Carleman
namespace FiniteInterfaceAudit

universe u v w x

local macro "bridge_enumerations" : tactic => `(tactic|
  exact Iff.intro
    (by
      intro enumerated d index _
      exact @enumerated d index (Fintype.ofFinite index))
    (by
      intro finite d index _
      exact @finite d index inferInstance))

theorem finite_halfspace_analytic_realization_iff :
    (type_of% (@finite_halfspace_analytic_realization.{u})) ↔
    (type_of% (@finite_halfspace_analytic_realization_of_finite.{u})) := by
  bridge_enumerations
#print axioms finite_halfspace_analytic_realization_iff

theorem finite_halfspace_positive_potential_domain_and_graph_iff :
    (type_of% (@finite_halfspace_positive_potential_domain_and_graph.{u})) ↔
    (type_of% (@finite_halfspace_positive_potential_domain_and_graph_of_finite.{u})) := by
  bridge_enumerations
#print axioms finite_halfspace_positive_potential_domain_and_graph_iff

theorem finite_halfspace_heat_continuous_data_iff :
    (type_of% (@finite_halfspace_heat_continuous_data.{u, v, w, x})) ↔
    (type_of% (@finite_halfspace_heat_continuous_data_of_finite.{u, v, w, x})) := by
  bridge_enumerations
#print axioms finite_halfspace_heat_continuous_data_iff

theorem finite_halfspace_p1_filtered_observation_control_iff :
    (type_of% (@Physical.finite_halfspace_p1_filtered_observation_control.{u, v})) ↔
    (type_of% (@Physical.finite_halfspace_p1_filtered_observation_control_of_finite.{u, v})) := by
  bridge_enumerations
#print axioms finite_halfspace_p1_filtered_observation_control_iff

theorem finite_halfspace_p1_physical_load_carleman_iff :
    (type_of% (@Physical.finite_halfspace_p1_physical_load_carleman.{u, v})) ↔
    (type_of% (@Physical.finite_halfspace_p1_physical_load_carleman_of_finite.{u, v})) := by
  bridge_enumerations
#print axioms finite_halfspace_p1_physical_load_carleman_iff

theorem finite_halfspace_p1_physical_observation_control_iff :
    (type_of% (@Physical.finite_halfspace_p1_physical_observation_control.{u, v})) ↔
    (type_of% (@Physical.finite_halfspace_p1_physical_observation_control_of_finite.{u, v})) := by
  bridge_enumerations
#print axioms finite_halfspace_p1_physical_observation_control_iff

theorem finite_halfspace_dirichlet_domain_le_h2_iff :
    (type_of% (@finite_halfspace_dirichlet_domain_le_h2.{u})) ↔
    (type_of% (@finite_halfspace_dirichlet_domain_le_h2_of_finite.{u})) := by
  bridge_enumerations
#print axioms finite_halfspace_dirichlet_domain_le_h2_iff

theorem finite_halfspace_dirichlet_domain_eq_h2_iff :
    (type_of% (@finite_halfspace_dirichlet_domain_eq_h2.{u})) ↔
    (type_of% (@finite_halfspace_dirichlet_domain_eq_h2_of_finite.{u})) := by
  bridge_enumerations
#print axioms finite_halfspace_dirichlet_domain_eq_h2_iff

theorem finite_halfspace_dirichlet_graph_estimate_iff :
    (type_of% (@finite_halfspace_dirichlet_graph_estimate.{u})) ↔
    (type_of% (@finite_halfspace_dirichlet_graph_estimate_of_finite.{u})) := by
  bridge_enumerations
#print axioms finite_halfspace_dirichlet_graph_estimate_iff

theorem finite_halfspace_weak_C2_heat_both_signs_iff :
    (type_of% (@finite_halfspace_weak_C2_heat_both_signs.{u})) ↔
    (type_of% (@finite_halfspace_weak_C2_heat_both_signs_of_finite.{u})) := by
  bridge_enumerations
#print axioms finite_halfspace_weak_C2_heat_both_signs_iff

theorem finite_halfspace_weak_interval_C2_heat_both_signs_iff :
    (type_of% (@finite_halfspace_weak_interval_C2_heat_both_signs.{u})) ↔
    (type_of% (@finite_halfspace_weak_interval_C2_heat_both_signs_of_finite.{u})) := by
  bridge_enumerations
#print axioms finite_halfspace_weak_interval_C2_heat_both_signs_iff

theorem finite_halfspace_original_weak_C2_heat_both_signs_iff :
    (type_of% (@finite_halfspace_original_weak_C2_heat_both_signs.{u})) ↔
    (type_of% (@finite_halfspace_original_weak_C2_heat_both_signs_of_finite.{u})) := by
  bridge_enumerations
#print axioms finite_halfspace_original_weak_C2_heat_both_signs_iff

theorem finite_halfspace_p1_realization_iff :
    (type_of% (@finite_halfspace_p1_realization.{u, v})) ↔
    (type_of% (@finite_halfspace_p1_realization_of_finite.{u, v})) := by
  bridge_enumerations
#print axioms finite_halfspace_p1_realization_iff

theorem finite_halfspace_positive_potential_heat_CE_iff :
    (type_of% (@finite_halfspace_positive_potential_heat_CE.{u})) ↔
    (type_of% (@finite_halfspace_positive_potential_heat_CE_of_finite.{u})) := by
  bridge_enumerations
#print axioms finite_halfspace_positive_potential_heat_CE_iff

theorem positive_potential_conforming_continuous_data_iff :
    (type_of% (@Physical.positive_potential_conforming_continuous_data.{u})) ↔
    (type_of% (@Physical.positive_potential_conforming_continuous_data_of_finite.{u})) := by
  bridge_enumerations
#print axioms positive_potential_conforming_continuous_data_iff

theorem finite_halfspace_p1_positive_potential_physical_control_iff :
    (type_of% (@Physical.finite_halfspace_p1_positive_potential_physical_control.{u, v})) ↔
    (type_of% (@Physical.finite_halfspace_p1_positive_potential_physical_control_of_finite.{u, v})) := by
  bridge_enumerations
#print axioms finite_halfspace_p1_positive_potential_physical_control_iff

theorem finite_halfspace_p1_positive_potential_carleman_iff :
    (type_of% (@Physical.finite_halfspace_p1_positive_potential_carleman.{u, v})) ↔
    (type_of% (@Physical.finite_halfspace_p1_positive_potential_carleman_of_finite.{u, v})) := by
  bridge_enumerations
#print axioms finite_halfspace_p1_positive_potential_carleman_iff

theorem finite_halfspace_positive_potential_interval_heat_CE_iff :
    (type_of% (@finite_halfspace_positive_potential_interval_heat_CE.{u})) ↔
    (type_of% (@finite_halfspace_positive_potential_interval_heat_CE_of_finite.{u})) := by
  bridge_enumerations
#print axioms finite_halfspace_positive_potential_interval_heat_CE_iff

theorem finite_tensor_test_bounds_iff :
    (type_of% (@finite_tensor_test_bounds.{u})) ↔
    (type_of% (@tensor_test_bounds.{u})) := by
  constructor
  · intro enumerated d S L T η f ψ hη hf hd
    have one (l : L) := @enumerated d S (ULift Unit) inferInstance T (fun _ => η l)
      (fun _ => f l) (fun _ => ψ l) (fun _ => hη l) (fun _ => hf l) (fun _ => hd l)
    choose A B C D hA hC hB hD using one
    exact ⟨fun l => A l default, fun l => B l default, fun l => C l default,
      fun l => D l default, fun l => hA l default, fun l => hC l default,
      fun l => hB l default, fun l => hD l default⟩
  · intro unrestricted d S L _
    exact @unrestricted d S L
#print axioms finite_tensor_test_bounds_iff

end FiniteInterfaceAudit
