cask "mic-router" do
  version "2.0.0"
  sha256 "2a7e6f7281898b79b3b907b362af25a0221c8b30af1df04a4e83844ead487efe"

  url "https://github.com/nanoac/mic-router/releases/download/v#{version}/MicRouter-app-arm64.zip"
  name "MicRouter"
  desc "Automatic macOS microphone router for Xiaomi Bluetooth Remote 2 Pro (SayAll) & keyboard Fn"
  homepage "https://github.com/nanoac/mic-router"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "MicRouter.app"

  uninstall quit: "com.microuter.app"

  zap trash: [
    "~/Library/Caches/com.microuter.app",
    "~/Library/HTTPStorages/com.microuter.app",
    "~/Library/Logs/MicRouter.log",
    "~/Library/Preferences/com.microuter.app.plist",
  ]

  caveats <<~EOS
    MicRouter is open-source and currently ad-hoc signed (not Apple notarized).
    • If Gatekeeper blocks first launch, run:
        brew reinstall --cask --no-quarantine nanoac/tap/mic-router
      or click "Open Anyway" in System Settings → Privacy & Security.
    • To remove all settings and logs completely:
        brew uninstall --cask --zap nanoac/tap/mic-router
  EOS
end
