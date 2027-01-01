cask "retty" do
  arch arm: "arm64", intel: "x86_64"

  version "2.10.1"
  sha256 arm:   "826e3176b494fd3001bbc9b82dc900300ae8687ca24f4ad977a83aedeaa21734",
         intel: "2d55021643412fee65f34ab537414f824f19f34f63a1c265e6f1e7fa29aca28c"

  url "https://github.com/isitlive/retty/releases/download/v#{version}/Retty-#{version}-#{arch}.dmg"
  name "Retty"
  desc "Native SSH terminal workspace with zero-config static daemon, persistent sessions, and Agent Scratchpad"
  homepage "https://isitlive.github.io/retty/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Retty.app"
  binary "#{appdir}/Retty.app/Contents/MacOS/retty"

  postflight_steps do
    # Retty macOS builds currently use local ad-hoc signing (not Apple notarized).
    # Clear quarantine only after Homebrew verifies the pinned SHA-256 above.
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Retty.app"],
        must_succeed: false
  end

  uninstall quit: "dev.retty.desktop"

  zap trash: [
    "~/.config/retty",
    "~/Library/Preferences/dev.retty.desktop.plist",
  ]
end
