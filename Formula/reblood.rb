class Reblood < Formula
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.2.0/reblood-0.2.0-macos-arm64.tar.gz"
    sha256 "2e77635aa028b3c3e8fccb1b71e8ea88d79f7bbe3b81ec566367ca1e465cab1f"
  end

  on_linux do
    on_arm do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.2.0/reblood-0.2.0-linux-arm64.tar.gz"
      sha256 "0a0f765c08bad4628b810d55878736d8a7d1d391b95de844a008419134454ec4"
    end
    on_intel do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.2.0/reblood-0.2.0-linux-x86_64.tar.gz"
      sha256 "49de6b053925259a99fead6468b2b399dff410b661873ca750bd75ec90228ac6"
    end
  end

  def install
    bin.install "reblood"
  end

  test do
    assert_equal "reblood #{version}", shell_output("#{bin}/reblood --version").strip
    system bin/"reblood", "init"
    assert_path_exists testpath/".reblood.toml"
  end
end
