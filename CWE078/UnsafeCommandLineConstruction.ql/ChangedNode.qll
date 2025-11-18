import javascript
module ChangedNode {
abstract class ChangedNode extends DataFlow::Node {}
class Cn extends int {
Cn() {
  this = [ 11  ..  25 ]
}
}
class InsertNode_Co_Four_Four extends ChangedNode {
InsertNode_Co_Four_Four() {
  exists(int startColumn | 
startColumn instanceof  Cn and
  exists(int endColumn | 
endColumn instanceof  Cn and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",4,startColumn,4,endColumn) and
  this = node )
)
)
}
}
class Cq extends int {
Cq() {
  this = [ 6  ..  9 ]
}
}
class UpdateNode_Cr_Four_Four extends ChangedNode {
UpdateNode_Cr_Four_Four() {
  exists(int startColumn | 
startColumn instanceof  Cq and
  exists(int endColumn | 
endColumn instanceof  Cq and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",4,startColumn,4,endColumn) and
  this = node )
)
)
}
}
class Ct extends int {
Ct() {
  this = [ 11  ..  18 ]
}
}
class InsertNode_Cu_Four_Four extends ChangedNode {
InsertNode_Cu_Four_Four() {
  exists(int startColumn | 
startColumn instanceof  Ct and
  exists(int endColumn | 
endColumn instanceof  Ct and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",4,startColumn,4,endColumn) and
  this = node )
)
)
}
}
class Cw extends int {
Cw() {
  this = [ 22  ..  25 ]
}
}
class InsertNode_Cx_Four_Four extends ChangedNode {
InsertNode_Cx_Four_Four() {
  exists(int startColumn | 
startColumn instanceof  Cw and
  exists(int endColumn | 
endColumn instanceof  Cw and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",4,startColumn,4,endColumn) and
  this = node )
)
)
}
}
class Cz extends int {
Cz() {
  this = [ 15  ..  31 ]
}
}
class InsertNode_CA_Eight_Eight extends ChangedNode {
InsertNode_CA_Eight_Eight() {
  exists(int startColumn | 
startColumn instanceof  Cz and
  exists(int endColumn | 
endColumn instanceof  Cz and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",8,startColumn,8,endColumn) and
  this = node )
)
)
}
}
class CC extends int {
CC() {
  this = [ 10  ..  13 ]
}
}
class UpdateNode_CD_Eight_Eight extends ChangedNode {
UpdateNode_CD_Eight_Eight() {
  exists(int startColumn | 
startColumn instanceof  CC and
  exists(int endColumn | 
endColumn instanceof  CC and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",8,startColumn,8,endColumn) and
  this = node )
)
)
}
}
class CF extends int {
CF() {
  this = [ 15  ..  24 ]
}
}
class InsertNode_CG_Eight_Eight extends ChangedNode {
InsertNode_CG_Eight_Eight() {
  exists(int startColumn | 
startColumn instanceof  CF and
  exists(int endColumn | 
endColumn instanceof  CF and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",8,startColumn,8,endColumn) and
  this = node )
)
)
}
}
class CI extends int {
CI() {
  this = [ 28  ..  31 ]
}
}
class InsertNode_CJ_Eight_Eight extends ChangedNode {
InsertNode_CJ_Eight_Eight() {
  exists(int startColumn | 
startColumn instanceof  CI and
  exists(int endColumn | 
endColumn instanceof  CI and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",8,startColumn,8,endColumn) and
  this = node )
)
)
}
}
class CL extends int {
CL() {
  this = [ 19  ..  33 ]
}
}
class InsertNode_CM_OneZero_OneZero extends ChangedNode {
InsertNode_CM_OneZero_OneZero() {
  exists(int startColumn | 
startColumn instanceof  CL and
  exists(int endColumn | 
endColumn instanceof  CL and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",10,startColumn,10,endColumn) and
  this = node )
)
)
}
}
class CO extends int {
CO() {
  this = [ 14  ..  17 ]
}
}
class UpdateNode_CP_OneZero_OneZero extends ChangedNode {
UpdateNode_CP_OneZero_OneZero() {
  exists(int startColumn | 
startColumn instanceof  CO and
  exists(int endColumn | 
endColumn instanceof  CO and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",10,startColumn,10,endColumn) and
  this = node )
)
)
}
}
class CR extends int {
CR() {
  this = [ 19  ..  26 ]
}
}
class InsertNode_CS_OneZero_OneZero extends ChangedNode {
InsertNode_CS_OneZero_OneZero() {
  exists(int startColumn | 
startColumn instanceof  CR and
  exists(int endColumn | 
endColumn instanceof  CR and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",10,startColumn,10,endColumn) and
  this = node )
)
)
}
}
class CU extends int {
CU() {
  this = [ 30  ..  33 ]
}
}
class InsertNode_CV_OneZero_OneZero extends ChangedNode {
InsertNode_CV_OneZero_OneZero() {
  exists(int startColumn | 
startColumn instanceof  CU and
  exists(int endColumn | 
endColumn instanceof  CU and
  exists(DataFlow::Node node |
    node.hasLocationInfo("/home/lllssskkk/code/differentialAnalysis/DifferentialAlertAnalysis/SecBench.js/command-injection/whereis/Vul/sourceCode/node_modules/whereis/index.js",10,startColumn,10,endColumn) and
  this = node )
)
)
}
}
}