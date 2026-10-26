import CyclicTag.Registry
import CyclicTag.Generated.Certificates4
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
theorem variable_all_4 : checkAllUsing registry pick4 4 4 = true := by decide +kernel
end CyclicTag.Generated
