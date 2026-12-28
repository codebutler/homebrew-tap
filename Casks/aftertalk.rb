cask "aftertalk" do
  version "1.0.1"
  sha256 "fabb9aff058ea511457de82b5d42e286defc7aa12bf607ce4abc4cc961c7ad2b"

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
