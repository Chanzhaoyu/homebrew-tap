cask "reblood" do
  version "0.1.8"
  sha256 "bbc036d1016179ebe8baa8d2d2a09eab58dd8bc26e50935e5af4cc8ad8b5752b"

  url "https://github.com/Chanzhaoyu/reblood/releases/download/v#{version}/reblood-#{version}-macos-arm64.tar.gz"
  name "ReBlood"
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "reblood"
end
