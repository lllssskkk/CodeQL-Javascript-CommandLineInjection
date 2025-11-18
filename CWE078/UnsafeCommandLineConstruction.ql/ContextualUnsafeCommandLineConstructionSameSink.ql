/**
 * @name Contextual-Command-Line-Injection
 * @kind path-problem
 * @problem.severity warning
 * @precision high
 * @id js/prototype-polluting
 * @tags security
 *       external/cwe/cwe-078
 *       external/cwe/cwe-079
 *       external/cwe/cwe-094
 *       external/cwe/cwe-400
 *       external/cwe/cwe-915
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
  cfg.hasFlowPath(source, sink) and
  changedNodeFlowCfg.hasFlowPath(changedNodeSource, sink)
select sink, source, sink, "test"
