import CyclicTag.Registry
import CyclicTag.Generated.Certificates5
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
theorem fixed_all_4 : checkAllFixedUsing registry pick5 4 4 = true := by decide +kernel
end CyclicTag.Generated
