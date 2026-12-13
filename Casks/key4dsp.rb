cask "key4dsp" do
  version "0.2.0"
  sha256 "915572c9b1f371cac98aa4513d6a81b17ffcf25fab529ceabee1eef841049be0"

  url "https://github.com/KustomApe/key4DSP/releases/download/v#{version}/key4DSP-#{version}-macos.zip"
  name "key4DSP"
  desc "Menu bar keystroke visualizer for screen recordings and presentations"
  homepage "https://github.com/KustomApe/key4DSP"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "key4DSP.app"

  # Developer ID で署名・公証していない（アドホック署名の）ため、検疫属性を外して起動できるようにする
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/key4DSP.app"],
        writable_paths: ["key4DSP.app"],
        writable_base:  :appdir
  end

  uninstall quit: "local.key4dsp.key4DSP"

  zap trash: [
    "~/Library/Preferences/local.key4dsp.key4DSP.plist",
    "~/Library/Preferences/local.keyc4ster.KeyC4ster.plist",
  ]

  caveats <<~EOS
    初回起動時に「入力監視」の許可が必要です:
      システム設定 › プライバシーとセキュリティ › 入力監視 で key4DSP をオン
    アップデート後に表示されなくなったら、一覧から一度削除して許可し直してください。
  EOS
end
