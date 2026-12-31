cask "alera" do
  version "0.110.0"
  sha256 "b57870a22250dc63531ea7d2bc4e07df4e04222adf482ab3d442565dec3eea80"

  url "https://github.com/leynier/alera/releases/download/v#{version}/alera-#{version}-macos.tar.gz",
      verified: "github.com/leynier/alera/"
  name "Alera"
  desc "Native agentic development environment for terminals, worktrees, and CLI agents"
  homepage "https://alera.build/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # CI builds the macOS app on an Apple Silicon runner only, and the app targets
  # macOS 14. Claiming more would install a bundle that cannot run.
  # Homebrew treats a symbol as "this version or newer"; the string comparison
  # form (`">= :sonoma"`) is deprecated and warns on every brew command.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Alera.app"

  # Homebrew quarantines what it downloads and the release build is not
  # notarized yet, so without this Gatekeeper refuses to open the app at all.
  # Remove this block once Developer ID signing and notarization are configured.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Alera.app"],
                   sudo: false
  end

  uninstall quit: "dev.leynier.alera"

  zap trash: [
    "~/Library/Application Support/dev.leynier.alera",
    "~/Library/Caches/dev.leynier.alera",
    "~/Library/HTTPStorages/dev.leynier.alera",
    "~/Library/Preferences/dev.leynier.alera.plist",
    "~/Library/Saved Application State/dev.leynier.alera.savedState",
  ]
end
