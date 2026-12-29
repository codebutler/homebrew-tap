cask "aftertalk" do
  version "1.1.0"
  sha256 "f34108daca659ed4d16b83fdc7e0dc8a11d38dbb5e8d95756cec990ed2f3b859"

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
