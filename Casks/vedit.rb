cask "vedit" do
  version "0.2.13"
  sha256 "1ea636e1a6eedac90ef689dc2bbd88a6f648191fd444f5571db49ad48184a9ff"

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

  # 予約投稿のエージェント (アプリを閉じていても公開する) も止める
  uninstall quit:      "com.kustomape.vedit",
            launchctl: "com.kustomape.vedit.scheduled"

  zap trash: [
    "~/Library/Application Support/com.kustomape.vedit",
    "~/Library/Caches/com.kustomape.vedit",
    "~/Library/LaunchAgents/com.kustomape.vedit.scheduled.plist",
    "~/Library/Preferences/com.kustomape.vedit.plist",
    "~/Library/Saved Application State/com.kustomape.vedit.savedState",
  ]

  caveats <<~EOS
    ~/dev/eisukenakanishi.com があれば自動で開きます。ほかの場所なら ⌘O で選んでください。
    公開 (push と make deploy) には、パスフレーズを聞かれない SSH 鍵 (ssh-agent / キーチェーン) が必要です。
  EOS
end
