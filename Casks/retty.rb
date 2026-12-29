cask "retty" do
  arch arm: "arm64", intel: "x86_64"

  version "2.3.0"
  sha256 arm:   "15d74ecf1f811c36f9ed925a21ac2589505dea9fcef7cba16f3efaaf9905bdae",
         intel: "90c5186b9ec435e747c7c1fb8dc23badfe54ac5a8c2bbd0056c4c894c051be4a"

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
