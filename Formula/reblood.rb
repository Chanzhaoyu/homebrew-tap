class Reblood < Formula
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood"
  version "0.3.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.3.1/reblood-0.3.1-macos-arm64.tar.gz"
    sha256 "46f775e0cb1eb49563398da0cd131e430b4e4f3f139ec76bb6ffb6c153d750f2"
  end

  on_linux do
    on_arm do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.3.1/reblood-0.3.1-linux-arm64.tar.gz"
      sha256 "dcfebdeaba050f9a9849b2d9af2da8c64d06132c43e9b0d7405f83f0d767b5fe"
    end
    on_intel do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.3.1/reblood-0.3.1-linux-x86_64.tar.gz"
      sha256 "0a4bab023acb66ecf8d97bf824bc02e64fb3b245d411b1fdc20bc37ff39050a7"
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
