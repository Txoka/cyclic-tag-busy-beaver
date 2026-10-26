import CyclicTag.Registry
import CyclicTag.Generated.Certificates6
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
theorem fixed_all_5 : checkAllFixedUsing registry pick6 7 5 = true := by decide +kernel
end CyclicTag.Generated
