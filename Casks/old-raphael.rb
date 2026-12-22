cask "old-raphael" do
  version "0.1.0"
  sha256 "ada713995167cc4be0ebd7bf9c96eac5b8f999b576a2847ce2912be742d6384d"

  url "https://github.com/Prigoistic/Raphael/releases/download/v#{version}/Raphael.dmg"
  name "Raphael"
  desc "Searches saved agent conversations, memory files and notes on this Mac"
  homepage "https://github.com/Prigoistic/Raphael"

  livecheck do
    skip "0.1.0 is the only release"
  end

  depends_on macos: :sonoma

  app "Raphael.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Raphael.app"]
  end

  uninstall quit: "io.github.Prigoistic.Raphael"

  # No zap on purpose: Raphael v2 keeps its data in the same folder.
  caveats <<~EOS
    This is the finished first version of Raphael. Work continues in Raphael v2.

    Do not install it beside Raphael v2. Both are Raphael.app, and both keep data in
      ~/Library/Application Support/Raphael
    Uninstalling, even with --zap, leaves that folder alone. Do not delete it by hand
    if you use Raphael v2.

    The `raphael` command is not part of this cask. If ~/.local/bin/raphael already
    exists, it is neither replaced nor removed.

    The app is signed ad hoc and not notarized; this cask clears its quarantine flag.
  EOS
end
