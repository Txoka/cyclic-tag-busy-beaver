import CyclicTag.Registry
import CyclicTag.Generated.Certificates5
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
theorem variable_all_5 : checkAllUsing registry pick5 6 5 = true := by decide +kernel
end CyclicTag.Generated
