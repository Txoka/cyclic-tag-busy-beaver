import CyclicTag.Registry
import CyclicTag.Generated.Certificates1
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
theorem variable_all_1 : checkAllUsing registry pick1 0 1 = true := by decide +kernel
end CyclicTag.Generated
