var exec = require("child_process").exec;

exports.main = function runCommand(userInput) {
  // ! userInput at line 5 is not a sink because codeQL cannot see the type of userInput is a string
  exec(userInput, function (error, stdout, stderr) {
    if (error) {
      console.error(`Error: ${error}`);
      return;
    }
    console.log(`Output: ${stdout}`);
  });
}
