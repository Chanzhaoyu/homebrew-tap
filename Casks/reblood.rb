cask "reblood" do
  version "0.3.1"
  sha256 "46f775e0cb1eb49563398da0cd131e430b4e4f3f139ec76bb6ffb6c153d750f2"

  url "https://github.com/Chanzhaoyu/reblood/releases/download/v#{version}/reblood-#{version}-macos-arm64.tar.gz"
  name "ReBlood"
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "reblood"
end
