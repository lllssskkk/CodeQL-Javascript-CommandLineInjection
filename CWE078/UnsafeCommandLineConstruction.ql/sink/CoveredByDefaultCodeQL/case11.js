const path = require("path");
const { exec } = require("child_process");


function runTool(userInput) {
  // ! userInput at line 7 is a JoinedPathEndingInCommandExecutionSink
  const fullPath = path.join("/usr/local/bin", userInput);

  exec(fullPath, (err, stdout, stderr) => {
    if (err) {
      console.error("Error:", err);
      return;
    }
    console.log(stdout);
  });
}

runTool(process.argv[2]);
