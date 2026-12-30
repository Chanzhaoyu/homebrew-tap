class Reblood < Formula
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood"
  version "0.1.6"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.6/reblood-0.1.6-macos-arm64.tar.gz"
    sha256 "3307d5243582af667e84323ba2535c4d56d704cf0f87b16cbd21aee26b56f0b3"
  end

  on_linux do
    on_arm do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.6/reblood-0.1.6-linux-arm64.tar.gz"
      sha256 "d0db5fc410621bf9af7d5bf9afaea4b7712a7710f762566513cfd0ab613dada2"
    end
    on_intel do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.6/reblood-0.1.6-linux-x86_64.tar.gz"
      sha256 "c9f88c7a24501ad9e3698c101eac45fb534cd0eda371ec8657c20fc7d634325d"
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
