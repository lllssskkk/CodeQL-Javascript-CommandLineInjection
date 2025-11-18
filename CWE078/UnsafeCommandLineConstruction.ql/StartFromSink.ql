
import javascript
import UnsafeShellCommandConstructionQuery
import ChangedNodeFlow
import DataFlow::PathGraph
import FlowToChangedNode

from
  DataFlow::PathNode source, DataFlow::PathNode sink, UnsafeCommandLineShell::Configuration cfg,
  DataFlow::PathNode changedNodeSource, DataFlow::PathNode changedNodeSink,
  ChangedNodeFlow::Configuration changedNodeFlowCfg, DataFlow::Node changedNode, 
  FlowToChangedNode::Configuration flowToChangedNodeCfg
where
  cfg.hasFlow(source.getNode(), sink.getNode()) and
  flowToChangedNodeCfg.hasFlow(sink.getNode(), changedNodeSource.getNode())
select changedNodeSource, sink, changedNodeSource, "test"
