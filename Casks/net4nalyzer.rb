cask "net4nalyzer" do
  version "0.4.0"
  sha256 "83bb49e55c684f3c3c07acfb8d68b88a870a4df531ce99580a3456d9af43864f"

  url "https://github.com/KustomApe/net4nalyzer/releases/download/v#{version}/Net4nalyzer-macos-arm64.zip"
  name "Net4nalyzer"
  desc "Bandwidth, latency, Wi-Fi, LAN device and security analyzer for the menu bar"
  homepage "https://github.com/KustomApe/net4nalyzer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Net4nalyzer.app"
  binary "#{appdir}/Net4nalyzer.app/Contents/MacOS/net4nalyzer"

  # The app is ad-hoc signed, not notarised: let Gatekeeper open it.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Net4nalyzer.app"],
        writable_paths: ["Net4nalyzer.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/Net4nalyzer",
    "~/Library/Preferences/dev.net4nalyzer.app.plist",
  ]
end
