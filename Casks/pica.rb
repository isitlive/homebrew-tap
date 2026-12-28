cask "pica" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.0"
  sha256 arm:   "411bc8e0ef1d8859baef3d6b4cd9d282207a792d4149944878fa1ffd95857f87",
         intel: "5139fb636fe6ad1520fa78766c07b6a37c30892c56cd3b7ef72af48b03ca7851"

  url "https://github.com/isitlive/pica/releases/download/v#{version}/Pica-#{version}-#{arch}.dmg"
  name "Pica"
  desc "Local-first native GPU Markdown knowledge workbench & AI Agent CLI control plane"
  homepage "https://isitlive.github.io/pica/"

  livecheck do
    url :url
    strategy :github_latest
  end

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
