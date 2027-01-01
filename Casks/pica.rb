cask "pica" do
  version "1.9.3"
  sha256 "9217fd5f11b1e242cef184a78131356e97fb610f75e1c39510e03ff5469bfe2a"

  url "https://github.com/isitlive/pica/releases/download/v#{version}/Pica-#{version}-arm64.dmg"
  name "Pica"
  desc "Local-first native GPU Markdown knowledge workbench & AI Agent CLI control plane"
  homepage "https://isitlive.github.io/pica/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Pica.app"
  binary "#{appdir}/Pica.app/Contents/MacOS/pica"

  postflight_steps do
    # Pica macOS builds currently use local ad-hoc signing (not Apple notarized).
    # Clear quarantine only after Homebrew verifies the pinned SHA-256 above.
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Pica.app"],
        must_succeed: false
  end

  uninstall quit: "io.github.isitlive.pica"

  zap trash: [
    "~/Library/Application Support/Pica",
    "~/Library/Caches/Pica",
    "~/Library/Preferences/io.github.isitlive.pica.plist",
  ]
end
