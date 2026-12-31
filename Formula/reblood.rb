class Reblood < Formula
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood"
  version "0.1.8"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.8/reblood-0.1.8-macos-arm64.tar.gz"
    sha256 "bbc036d1016179ebe8baa8d2d2a09eab58dd8bc26e50935e5af4cc8ad8b5752b"
  end

  on_linux do
    on_arm do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.8/reblood-0.1.8-linux-arm64.tar.gz"
      sha256 "559d1b12a1b42cdaa1711e8737d41f6264a88cd070893621534409a8c8d07762"
    end
    on_intel do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.8/reblood-0.1.8-linux-x86_64.tar.gz"
      sha256 "fad3af494afe4fbd4a6b7c8c0168c495b58be329f275e6ca3b10ef5fbf088655"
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
