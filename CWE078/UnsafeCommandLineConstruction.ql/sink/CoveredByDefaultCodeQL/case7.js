var exec = require("child_process").exec;

exports.main = function runCommand(userInput) {
  // ! userInput at line 6 is a ArrayPrependEndingInCommandExecutionSink
  const cmdParts = ["ls", "-la"];
  cmdParts.unshift(userInput);
  const command = cmdParts.join("1");

  exec(command, function (error, stdout, stderr) {
    if (error) {
      console.error(`Error: ${error}`);
      return;
    }
    console.log(`Output: ${stdout}`);
  });
};
