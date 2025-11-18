/**
 * @name Old Unsafe Command Line Construction
 * @kind path-problem
 * @problem.severity warning
 * @precision high
 * @id js/command-injection
 * @tags security
 */

import javascript
import UnsafeShellCommandConstructionQuery
import DataFlow::PathGraph

from UnsafeCommandLineShell::Configuration cfg, DataFlow::PathNode source, DataFlow::PathNode sink
where
  cfg.hasFlowPath(source, sink) and
  source
      .getNode()
      .getLocation()
      .getFile()
      .getURL()
      .regexpMatch("^file:///home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/curling/Vul/sourceCode/node_modules/curling/.+$")
select sink, source, sink, "test"
