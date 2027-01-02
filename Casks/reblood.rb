cask "reblood" do
  version "0.2.0"
  sha256 "2e77635aa028b3c3e8fccb1b71e8ea88d79f7bbe3b81ec566367ca1e465cab1f"

  url "https://github.com/Chanzhaoyu/reblood/releases/download/v#{version}/reblood-#{version}-macos-arm64.tar.gz"
  name "ReBlood"
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "reblood"
end
