var cp = require("child_process");

exports.main = function runCommand(userInput) {
  // ! userInput at line 5 is a ShellTrueCommandExecutionSink 
  cp.spawn("git", ["blame", "--", userInput], { shell: true });
};
