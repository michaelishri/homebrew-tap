cask "scheduler" do
  version "0.3.1"
  sha256 "252b030d83d276d790253693df208d85ce248977139753f8a1dc57f8aa25a008"

  url "https://github.com/michaelishri/scheduler/releases/download/v#{version}/Scheduler-#{version}.zip"
  name "Scheduler"
  desc "Runs scripts on a schedule and shows their output"
  homepage "https://github.com/michaelishri/scheduler"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Scheduler.app"

  uninstall quit: "cc.mishri.scheduler"

  zap trash: [
    "~/.config/scheduler",
    "~/Library/Application Support/Scheduler",
    "~/Library/Preferences/cc.mishri.scheduler.plist",
    "~/Library/Preferences/cc.mishri.scheduler.sandbox.plist",
  ]

  caveats <<~EOS
    Scheduler.app is ad-hoc signed but is not Developer ID signed or notarized. If
    macOS blocks the first launch, open System Settings > Privacy & Security
    and choose Open Anyway.

    To let an agent use Scheduler over MCP, switch on "Allow agents to connect
    (MCP)" in its Settings and give the agent this command to launch:
      #{appdir}/Scheduler.app/Contents/MacOS/scheduler-mcp
    If macOS stops that command from starting, clear the download mark:
      xattr -dr com.apple.quarantine #{appdir}/Scheduler.app
  EOS
end
