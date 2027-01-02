cask "reblood" do
  version "0.1.10"
  sha256 "7c8a9be80d1a3d98958d1764254b3182407f8674903c2b9e9e6a26f0b9566755"

  url "https://github.com/Chanzhaoyu/reblood/releases/download/v#{version}/reblood-#{version}-macos-arm64.tar.gz"
  name "ReBlood"
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "reblood"
end
