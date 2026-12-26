cask "iconchanger" do
  version "1.5.1"
  sha256 "624ef0a1bd81d71e8e94a4bcfae6bc6e06583cc9f4353984025a0ad08f3b3244"

  url "https://github.com/Bengerthelorf/macIconChanger/releases/download/v#{version}/IconChanger.dmg"
  name "IconChanger"
  desc "Customize app and folder icons"
  homepage "https://github.com/Bengerthelorf/macIconChanger"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "IconChanger.app"

  zap trash: [
    "~/.iconchanger",
    "~/Library/Application Support/com.zhuhaoyu.IconChanger",
    "~/Library/Caches/com.zhuhaoyu.IconChanger",
    "~/Library/Preferences/com.zhuhaoyu.IconChanger.plist",
  ]
end
