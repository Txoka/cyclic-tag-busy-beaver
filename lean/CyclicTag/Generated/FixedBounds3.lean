import CyclicTag.Registry
import CyclicTag.Generated.Certificates4
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
theorem fixed_all_3 : checkAllFixedUsing registry pick4 3 3 = true := by decide +kernel
end CyclicTag.Generated
