import CyclicTag.Registry
import CyclicTag.Generated.Certificates3
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
theorem fixed_all_2 : checkAllFixedUsing registry pick3 2 2 = true := by decide +kernel
end CyclicTag.Generated
