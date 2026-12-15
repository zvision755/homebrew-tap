cask "mister-download-manager" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.0"
  sha256 arm:   "d7cefaeb7d49d0f358b95529a816e5239c04f537a4972692e7684e8e451df6f1",
         intel: "b7f21eac93c741d930b8f4c0e99f27130f2181f2b0138df54292e2cd6d647a96"

  url "https://github.com/anefzaoui/misterdownloadmanager/releases/download/v#{version}/MisterDownloadManager-#{version}-macos-#{arch}.dmg"
  name "Mister Download Manager"
  desc "Open-source multi-connection download manager"
  homepage "https://misterdownloadmanager.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Mister Download Manager.app"
  binary "#{appdir}/Mister Download Manager.app/Contents/MacOS/misterdownloadmanager-cli", target: "mdm"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Mister Download Manager.app"]
  end

  uninstall quit: "io.github.anefzaoui.misterdownloadmanager"

  zap trash: [
    "~/Library/Application Support/misterdownloadmanager",
    "~/Library/Caches/io.github.anefzaoui.misterdownloadmanager",
    "~/Library/Preferences/io.github.anefzaoui.misterdownloadmanager.plist",
    "~/Library/Saved Application State/io.github.anefzaoui.misterdownloadmanager.savedState",
  ]

  caveats <<~EOS
    Mister Download Manager for macOS is currently experimental and ad-hoc signed (not notarized by Apple).
    This cask verifies the official SHA-256 checksum and clears com.apple.quarantine on Mister Download Manager.app only.
    To keep Homebrew as the single update source, turn off "Check for updates at every start" in Help -> Check for updates.
  EOS
end
