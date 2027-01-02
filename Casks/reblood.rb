cask "reblood" do
  version "0.2.1"
  sha256 "631eba6cb234699f11a274944a0890685095862520a44db486c399475b55b8a8"

  url "https://github.com/Chanzhaoyu/reblood/releases/download/v#{version}/reblood-#{version}-macos-arm64.tar.gz"
  name "ReBlood"
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "reblood"
end
