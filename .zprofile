export LANG="en_US.UTF-8"
export LC_TIME="en_GB.UTF-8"
export LC_MEASUREMENT="en_GB.UTF-8"
export LC_PAPER="en_GB.UTF-8"

if [[ -x "/opt/homebrew/bin/brew" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

typeset -U path PATH
export PATH="$HOME/.bin:$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

export SPRING_OUTPUT_ANSI_ENABLED="ALWAYS"

if [[ "$OSTYPE" == "darwin"* ]]; then
  export JAVA_HOME="/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home"

  # https://github.com/testcontainers/testcontainers-dotnet/pull/1235
  export DOCKER_HOST="unix://$HOME/.colima/docker.sock"
  export TESTCONTAINERS_DOCKER_SOCKET_OVERRIDE="/var/run/docker.sock"
fi
