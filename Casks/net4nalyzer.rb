cask "net4nalyzer" do
  version "0.3.0"
  sha256 "a1b1a2a0d0825c634f6fea185a6301cb85750d7e99896f2f0b233cf24cbbfac4"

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
