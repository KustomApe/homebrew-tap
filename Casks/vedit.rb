cask "vedit" do
  version "0.2.10"
  sha256 "433c6dd426758083f04c634148efdaea1ebc2a0ae0c26faa29b37dda6d773fee"

  url "https://github.com/KustomApe/VEdit/releases/download/v#{version}/VEdit-#{version}.zip"
  name "VEdit"
  desc "Editor that writes and publishes the eisukenakanishi.com blog"
  homepage "https://github.com/KustomApe/VEdit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "VEdit.app"

  # The app is ad-hoc signed, not notarised: let Gatekeeper open it.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/VEdit.app"],
        writable_paths: ["VEdit.app"],
        writable_base:  :appdir
  end

  uninstall quit: "com.kustomape.vedit"

  zap trash: [
    "~/Library/Application Support/com.kustomape.vedit",
    "~/Library/Caches/com.kustomape.vedit",
    "~/Library/Preferences/com.kustomape.vedit.plist",
    "~/Library/Saved Application State/com.kustomape.vedit.savedState",
  ]

  caveats <<~EOS
    ~/dev/eisukenakanishi.com があれば自動で開きます。ほかの場所なら ⌘O で選んでください。
    公開 (push と make deploy) には、パスフレーズを聞かれない SSH 鍵 (ssh-agent / キーチェーン) が必要です。
  EOS
end
