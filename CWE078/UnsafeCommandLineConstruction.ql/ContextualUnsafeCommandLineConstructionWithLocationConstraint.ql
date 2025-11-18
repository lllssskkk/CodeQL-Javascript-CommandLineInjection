/**
 * @name Contextual Unsafe Command Line Construction Changed Node Can Be Sink With Location Constraint
 * @kind path-problem
 * @problem.severity warning
 * @precision high
 * @id js/command-injection
 * @tags security
 */

import javascript
import UnsafeShellCommandConstructionQuery
import ChangedNodeFlow
import FlowToChangedNode
import DataFlow::PathGraph

from
  UnsafeCommandLineShell::Configuration cfg, 
  ChangedNodeFlow::Configuration changedNodeFlowCfg,
  FlowToChangedNode::Configuration flowToChangedNodeCfg, 
  
  DataFlow::PathNode source,
  DataFlow::PathNode sink, 
  DataFlow::PathNode changedNodeSource, 
  DataFlow::PathNode changedNodeSink,
  DataFlow::Node changedNode, 
  DataFlow::PathNode changedNodeEquivalent,
  DataFlow::PathNode sinkEquivalent
where
  cfg.hasFlowPath(source, sink) and
  source
      .getNode()
      .getLocation()
      .getFile()
      .getURL()
      .regexpMatch("^file:///home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/.+$") and
  exists(DataFlow::MidPathNode mid |
    source.getASuccessor*() = mid and
    mid.getASuccessor*() = sink and
    (
      mid.getNode() = changedNode and changedNode instanceof ChangedNode
      or
      changedNodeFlowCfg.hasFlow(changedNodeSource.getNode(), mid.getNode())
    )
    or
    flowToChangedNodeCfg.hasFlowPath(sinkEquivalent, changedNodeEquivalent) and
    sinkEquivalent.getNode() = sink.getNode()
  )
select sink, source, sink, "test"
