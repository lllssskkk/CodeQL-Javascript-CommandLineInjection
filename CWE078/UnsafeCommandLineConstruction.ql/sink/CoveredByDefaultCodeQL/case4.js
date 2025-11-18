var exec = require("child_process").exec;

exports.main = function runCommand(userInput) {
  // ! userInput at line 5 is a StringConcatEndingInCommandExecutionSink
  exec("ls" + userInput, function (error, stdout, stderr) {
    if (error) {
      console.error(`Error: ${error}`);
      return;
    }
    console.log(`Output: ${stdout}`);
  });
}
