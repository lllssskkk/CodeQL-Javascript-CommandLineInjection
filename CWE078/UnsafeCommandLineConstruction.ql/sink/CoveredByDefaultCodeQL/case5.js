var exec = require("child_process").exec;

exports.main = function runCommand(userInput) {
  // ! userInput at line 7 is a ArrayAppendEndingInCommandExecutionSink
  const cmdParts = ["ls", "-la"];
  cmdParts.push(userInput);
  const command = cmdParts.join(" ");

  exec(command, function (error, stdout, stderr) {
    if (error) {
      console.error(`Error: ${error}`);
      return;
    }
    console.log(`Output: ${stdout}`);
  });
};
