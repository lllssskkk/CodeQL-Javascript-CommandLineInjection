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

from
  DataFlow::PathNode source, DataFlow::PathNode sink, UnsafeCommandLineShell::Configuration cfg,
  DataFlow::PathNode changedNodeSource, DataFlow::PathNode changedNodeSink,
  ChangedNodeFlow::Configuration changedNodeFlowCfg, DataFlow::Node changedNode
where
  exists(DataFlow::MidPathNode mid |
    source.getASuccessor*() = mid and
    mid.getASuccessor*() = sink and
    (
      mid.getNode() = changedNodeSink.getNode()
      or
      mid.getNode() = changedNode and changedNode instanceof ChangedNode
    )
  ) and
  cfg.hasFlowPath(source, sink) and
  changedNodeFlowCfg.hasFlowPath(changedNodeSource, changedNodeSink)
select sink, source, sink, "test"
