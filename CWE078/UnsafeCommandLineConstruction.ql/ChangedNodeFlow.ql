/**
 * @name Unsafe shell command constructed from library input
 * @description Using externally controlled strings in a command line may allow a malicious
 *              user to change the meaning of the command.
 * @kind path-problem
 * @problem.severity error
 * @security-severity 6.3
 * @precision high
 * @id js/shell-command-constructed-from-input
 * @tags correctness
 *       security
 *       external/cwe/cwe-078
 *       external/cwe/cwe-088
 */

import javascript
import semmle.javascript.security.dataflow.UnsafeShellCommandConstructionQuery
import ChangedNodeFlow
import DataFlow::PathGraph

from
  ChangedNodeFlow::Configuration changedNodeFlowCfg, DataFlow::PathNode changedNodeSource,
  DataFlow::PathNode changedNodeSink, DataFlow::Node changedNode
where changedNodeFlowCfg.hasFlowPath(changedNodeSource, changedNodeSink)
select changedNodeSink.getNode(), changedNodeSource, changedNodeSink,
  "Shell command built from library-controlled input."
