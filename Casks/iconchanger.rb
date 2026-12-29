cask "iconchanger" do
  version "1.5.2"
  sha256 "a5342d498f48d870a1852791c8e31da363ba0b0d3cc036469ad2c7592d949521"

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
