cask "rain" do
  version "1.0b2"
  sha256 "b900c8f5b8cfadd2c2ad8635623a2f60e5a383ab241aca111b26da6ab0309dfc"

  url "https://github.com/fharper/rain-tap-test/releases/download/v#{version}/rain.app.zip"
  name "Rain"
  desc "Menu bar app that plays rainforest sounds"
  homepage "https://github.com/fharper/rain-tap-test"

  livecheck do
    url :url
    regex(/^v?(.+)$/i)
    strategy :github_latest
  end

  depends_on :macos

  app "rain.app"

  uninstall quit: "dev.fred.rain"

  zap trash: [
    "~/Library/Application Scripts/dev.fred.rain",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.fred.rain.sfl*",
    "~/Library/Containers/dev.fred.rain",
  ]

  caveats <<~EOS
    Rain is not notarized, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
  EOS
end
