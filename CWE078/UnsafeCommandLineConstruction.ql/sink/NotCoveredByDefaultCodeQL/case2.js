var exec = require("child_process").exec;

exports.main = function runCommand(userInput) {
  // ! userInput at line 5 is not a sink because it is not at the end of the command
  var command = userInput + "ls";
  exec(command, function (error, stdout, stderr) {
    if (error) {
      console.error(`Error: ${error}`);
      return;
    }
    console.log(`Output: ${stdout}`);
  });
};
