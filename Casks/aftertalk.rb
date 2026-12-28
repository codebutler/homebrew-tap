cask "aftertalk" do
  version "1.0.2"
  sha256 "0c6029b74837db61445f5ed7325b7026ff9d59783e961e8763f9e0531c503a44"

  url "https://github.com/codebutler/AfterTalk/releases/download/v#{version}/AfterTalk-#{version}-macOS.dmg"
  name "AfterTalk"
  desc "Connect vintage Macintosh computers with modern macOS and Linux"
  homepage "https://codebutler.github.io/AfterTalk/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "AfterTalk.app"
  binary "#{appdir}/AfterTalk.app/Contents/MacOS/aft"

  zap trash: [
    "~/Library/Application Support/AfterTalk",
    "~/Library/Caches/com.codebutler.aftertalk",
    "~/Library/Preferences/com.codebutler.aftertalk.plist",
  ]
end
