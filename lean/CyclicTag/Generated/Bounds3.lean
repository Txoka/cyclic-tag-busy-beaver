import CyclicTag.Registry
import CyclicTag.Generated.Certificates3
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
theorem variable_all_3 : checkAllUsing registry pick3 2 3 = true := by decide +kernel
end CyclicTag.Generated
