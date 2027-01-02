class Reblood < Formula
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood"
  version "0.2.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.2.1/reblood-0.2.1-macos-arm64.tar.gz"
    sha256 "631eba6cb234699f11a274944a0890685095862520a44db486c399475b55b8a8"
  end

  on_linux do
    on_arm do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.2.1/reblood-0.2.1-linux-arm64.tar.gz"
      sha256 "e4a7738334e317eb0605e2c053f75436a8942590f3a366e1fc56883f0801a69a"
    end
    on_intel do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.2.1/reblood-0.2.1-linux-x86_64.tar.gz"
      sha256 "3a76aeb6782267a320f2b04fbf2caf4d60505ddd2f45ae8e3a78e581ae6fe68b"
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
