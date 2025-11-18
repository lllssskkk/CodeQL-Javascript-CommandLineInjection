var exec = require("child_process").exec;

exports.main = function runCommand(userInput) {
  console.log(userInput);
  console.error(userInput);
  console.debug(userInput);
  console.assert(x, userInput);
  // ! userInput at line 9 and 10 is a FormatedStringInCommandExecutionSink
  var x = util.format("Hi %s", userInput);
  var y = util.formatWithOptions(opts, "%d %s", userInput, msg);

  exec(x, function (error, stdout, stderr) {
    if (error) {
      console.error(`Error: ${error}`);
      return;
    }
    console.log(`Output: ${stdout}`);
  });

  exec(y, function (error, stdout, stderr) {
    if (error) {
      console.error(`Error: ${error}`);
      return;
    }
    console.log(`Output: ${stdout}`);
  });
};
