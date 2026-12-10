-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S0.CayleyGrowth.CayleyPyConjectureOneRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  rcases h with ⟨p, hp, P, N, _, hP⟩
  exact CayleyGrowth.cayleyPy_conjecture1_refuted ⟨p, hp, P, N, hP⟩
