class MicRouter < Formula
  desc "Automatic macOS microphone router for Xiaomi Bluetooth Remote 2 Pro (SayAll) & keyboard Fn (CLI)"
  homepage "https://github.com/nanoac/mic-router"
  url "https://github.com/nanoac/mic-router/releases/download/v2.0.0/mic-router-cli-arm64.zip"
  version "2.0.0"
  sha256 "ded722d8126e390f55544028e53256c9323a39ae2d0792116de2fb335b5495ba"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "mic-router"
  end

  service do
    run [opt_bin/"mic-router"]
    keep_alive true
    process_type :interactive
    log_path "#{Dir.home}/Library/Logs/mic-router-cli.log"
    error_log_path "#{Dir.home}/Library/Logs/mic-router-cli.log"
  end

  def caveats
    <<~EOS
      If mic-router requires macOS Input Monitoring / Accessibility permissions,
      grant access to:
        #{opt_bin}/mic-router
      in System Settings → Privacy & Security.
    EOS
  end

  test do
    assert_match "mic-router #{version}", shell_output("#{bin}/mic-router --version")
  end
end
