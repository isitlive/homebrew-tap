cask "retty" do
  arch arm: "arm64", intel: "x86_64"

  version "2.0.0"
  sha256 arm:   "29bdf6e3d4c2c8ea279e77665ce536ec2e806f00c8126badc1aa5983106026a6",
         intel: "30f2b8974af0bf55e00f36938242b1ebe2028ad3785a76908bd9a57929102ba2"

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
