class Reblood < Formula
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood"
  version "0.1.9"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.9/reblood-0.1.9-macos-arm64.tar.gz"
    sha256 "cb8187568c9c323dedee0759a082204e17ee44e8d3b799075cb447842828b84e"
  end

  on_linux do
    on_arm do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.9/reblood-0.1.9-linux-arm64.tar.gz"
      sha256 "2fe27d6ed1702022d5272d596524332ffce6c1d0f994a02651fab948f50a46c8"
    end
    on_intel do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.9/reblood-0.1.9-linux-x86_64.tar.gz"
      sha256 "688f25d7634b7e6c668e8d5507f6295f9283f973bb3a3aa3c735daff5711387d"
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
