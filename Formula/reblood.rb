class Reblood < Formula
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood"
  version "0.1.7"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.7/reblood-0.1.7-macos-arm64.tar.gz"
    sha256 "3b13c527f3b1ced24e30d5382d094b208c2a528191ce475c3de23932fad36827"
  end

  on_linux do
    on_arm do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.7/reblood-0.1.7-linux-arm64.tar.gz"
      sha256 "15ef83f4fd7aa4c018198b65bdc274cf686576f80fabf0b111e5906e1f0e5d8d"
    end
    on_intel do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.7/reblood-0.1.7-linux-x86_64.tar.gz"
      sha256 "c07036ea4b70cc26306d0a7a31d87b07d6dfa917495f5bbaad9fbbe4e3f1489b"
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
