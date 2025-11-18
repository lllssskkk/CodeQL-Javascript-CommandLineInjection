/**
 * @name Contextual-Command-Line-Injection
 * @kind path-problem
 * @problem.severity warning
 * @precision high
 * @id js/Command-Injection
 * @tags security
 */

import javascript
import UnsafeShellCommandConstructionQuery
import ChangedNodeFlow
import DataFlow::PathGraph
import FlowToChangedNode

from
  UnsafeCommandLineShell::Configuration cfg, ChangedNodeFlow::Configuration changedNodeFlowCfg,
  FlowToChangedNode::Configuration flowToChangedNodeCfg, DataFlow::PathNode source,
  DataFlow::PathNode sink, DataFlow::PathNode changedNodeSource, DataFlow::PathNode changedNodeSink,
  DataFlow::Node changedNode
where
  exists(DataFlow::MidPathNode mid |
    source.getASuccessor*() = mid and
    mid.getASuccessor*() = sink and
    (
      mid.getNode() = changedNode and changedNode instanceof ChangedNode
      or
      changedNodeFlowCfg.hasFlow(changedNodeSource.getNode(), mid.getNode())
      or
      flowToChangedNodeCfg.hasFlow(sink.getNode(), changedNodeSource.getNode())
    )
  ) and
  cfg.hasFlowPath(source, sink) and
  source
      .getNode()
      .getLocation()
      .getFile()
      .getURL()
      .regexpMatch("^file:///home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/libnmap/Vul/sourceCode/node_modules/libnmap/.+$")
select sink, source, sink, "test"
