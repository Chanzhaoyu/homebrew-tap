cask "reblood" do
  version "0.1.4"
  sha256 "cef2bb24380790436334124d9c398032fcdcd16d83c058f96171d064e28e3d53"

  url "https://github.com/Chanzhaoyu/reblood/releases/download/v#{version}/reblood-#{version}-macos-arm64.tar.gz"
  name "ReBlood"
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "reblood"
end
