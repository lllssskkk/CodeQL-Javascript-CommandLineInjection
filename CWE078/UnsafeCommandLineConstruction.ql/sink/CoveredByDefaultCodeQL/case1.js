var exec = require("child_process").exec;

exports.main = function runCommand(userInput) {
  // ! userInput at line 5 is a StringConcatEndingInCommandExecutionSink
  var command =  "ls" + userInput;
  exec(command, function (error, stdout, stderr) {
    if (error) {
      console.error(`Error: ${error}`);
      return;
    }
    console.log(`Output: ${stdout}`);
  });
}
