var exec = require("child_process").exec;

exports.main = function runCommand(userInput) {
  // ! userInput at line 5 is a ArrayAppendEndingInCommandExecutinSink
  const cmdParts = ["ls", userInput];
  const command = cmdParts.join("");

  exec(command, function (error, stdout, stderr) {
    if (error) {
      console.error(`Error: ${error}`);
      return;
    }
    console.log(`Output: ${stdout}`);
  });
};
