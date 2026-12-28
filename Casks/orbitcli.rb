# Written by packages/homebrew/make.mjs in Orbit's own repository.
cask "orbitcli" do
  arch arm: "arm64", intel: "x64"

  version :latest
  sha256 :no_check

  url "https://github.com/ValentinKathiru/orbit-releases/releases/latest/download/Orbit-mac-#{arch}.zip",
      verified: "github.com/ValentinKathiru/orbit-releases/"
  name "Orbit"
  desc "AI assistant for chat, code, research and agents, with a terminal command"
  homepage "https://orbitharness.ai/"

  auto_updates true
  conflicts_with cask: "orbit"
  depends_on macos: :sonoma

  app "Orbit.app"
  command_wrapper "orbit", content: <<~'SH'
    #!/bin/sh
    cli="${ORBIT_HOME:-$HOME/.orbit}/cli"
    n=0
    while [ ! -x "$cli/orbit" ]; do
      if [ $n = 0 ]; then
        echo "Orbit is getting ready. The first time can take a few minutes, and its window may ask you to sign in." >&2
        open -g -b ai.quantarc.orbit || exit 4
      fi
      n=$((n + 1)); [ $n -lt 900 ] || { echo "orbit: it isn't ready yet. Open the Orbit app, let it update, and try again." >&2; exit 4; }
      [ -e "$cli/wanted" ] || { mkdir -p "$cli"; echo package > "$cli/wanted"; }
      sleep 1
    done
    exec "$cli/orbit" "$@"
  SH
  command_wrapper "orbitcli", content: <<~'SH'
    #!/bin/sh
    cli="${ORBIT_HOME:-$HOME/.orbit}/cli"
    n=0
    while [ ! -x "$cli/orbit" ]; do
      if [ $n = 0 ]; then
        echo "Orbit is getting ready. The first time can take a few minutes, and its window may ask you to sign in." >&2
        open -g -b ai.quantarc.orbit || exit 4
      fi
      n=$((n + 1)); [ $n -lt 900 ] || { echo "orbit: it isn't ready yet. Open the Orbit app, let it update, and try again." >&2; exit 4; }
      [ -e "$cli/wanted" ] || { mkdir -p "$cli"; echo package > "$cli/wanted"; }
      sleep 1
    done
    exec "$cli/orbit" "$@"
  SH

  uninstall quit: "ai.quantarc.orbit"

  zap trash: [
    "~/.orbit",
    "~/Library/Application Support/Orbit",
  ]
end
