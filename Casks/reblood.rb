cask "reblood" do
  version "0.1.6"
  sha256 "3307d5243582af667e84323ba2535c4d56d704cf0f87b16cbd21aee26b56f0b3"

  url "https://github.com/Chanzhaoyu/reblood/releases/download/v#{version}/reblood-#{version}-macos-arm64.tar.gz"
  name "ReBlood"
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "reblood"
end
