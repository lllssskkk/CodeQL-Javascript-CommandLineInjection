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

from DataFlow::PathNode source, DataFlow::PathNode sink, UnsafeCommandLineShell::Configuration cfg
where cfg.hasFlowPath(source, sink)
select sink, source, sink, "test"
