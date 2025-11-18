import javascript
import semmle.javascript.DynamicPropertyAccess
import semmle.javascript.dataflow.InferredTypes
import semmle.javascript.PackageExports as Exports
//import semmle.javascript.dataflow.internal.CallGraphs
import ChangedNode::ChangedNode
import semmle.javascript.security.dataflow.UnsafeShellCommandConstructionCustomizations

module ChangedNodeFlow {
  /** A taint-tracking configuration for reasoning about prototype-polluting assignments. */
  class Configuration extends TaintTracking::Configuration {
    Configuration() { this = "ChangedNode" }

    override predicate isSource(DataFlow::Node node) { node instanceof ChangedNode }

    override predicate isSink(DataFlow::Node node) { any() }

    override predicate isAdditionalTaintStep(DataFlow::Node pred, DataFlow::Node succ) {
      DataFlow::localFieldStep(pred, succ)
    }
  }
}

class EvalTest extends DataFlow::Node {
  EvalTest() { exists(DataFlow::CallNode call | this = call and call.getCalleeName() = "eval") }
}

class ChangeCallNode extends DataFlow::Node {
  ChangeCallNode() {
    exists(DataFlow::CallNode call | this = call and call.getCalleeName() = "eval")
  }
}
