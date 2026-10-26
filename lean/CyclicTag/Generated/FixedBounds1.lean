import CyclicTag.Registry
import CyclicTag.Generated.Certificates2
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
theorem fixed_all_1 : checkAllFixedUsing registry pick2 1 1 = true := by decide +kernel
end CyclicTag.Generated
