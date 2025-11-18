const path = require("path");
const { execFile } = require("child_process");

// User-controlled input
function runTool(userInput) {
  // ! userInput at line 7 is a ShellTrueCommandExecutionSink
  execFile("ls", userInput, { shell: true }, (err, out) => {
    if (err) console.error(err);
    console.log(out);
  });
}

runTool(process.argv[2]);
