module

public import CapSetLowerBound.BootstrapCertsAndMain


@[expose] public section

namespace C4aCapSet

theorem cap_set_lower_bound : (22296736675 / 10000000000 : ℝ) < capSetConstant := by
  have h := cap_set_lower_bound_222967366751
  linarith

end C4aCapSet
