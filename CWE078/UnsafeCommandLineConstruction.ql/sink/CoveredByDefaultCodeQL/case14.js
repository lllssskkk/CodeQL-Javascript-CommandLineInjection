var cp = require("child_process");

exports.main = function runCommand(userInput) {
  // ! userInput at line 5 is a StringConcatEndingInCommandExecutionSink
  const cmdParts = ["ls", "-la"];
  cmdParts.push(userInput);
  const command = cmdParts.join(" ");

  cp.execFile("ls", command, { shell: true }, (err, stdout, stderr) => {
    if (err) {
      console.error("Error:", err);
      return;
    }
    console.log(stdout);
  });
};
