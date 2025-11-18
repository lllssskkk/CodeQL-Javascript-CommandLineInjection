var exec = require("child_process").exec;

exports.main = function runCommand(userInput) {
  // ! userInput at line 17 is a StringConcatEndingInCommandExecutionSink
  const command = buildCommand(userInput);
  exec(command, function (error, stdout, stderr) {
    if (error) {
      console.error(`Error: ${error}`);
      return;
    }
    console.log(`Output: ${stdout}`);
  });
};

function buildCommand(userArg) {
  const cmd = ["sh", "-c"];
  cmd.push(userArg); // source
  return cmd.join(" ");
}
