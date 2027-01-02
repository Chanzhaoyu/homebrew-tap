class Reblood < Formula
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood"
  version "0.1.10"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.10/reblood-0.1.10-macos-arm64.tar.gz"
    sha256 "7c8a9be80d1a3d98958d1764254b3182407f8674903c2b9e9e6a26f0b9566755"
  end

  on_linux do
    on_arm do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.10/reblood-0.1.10-linux-arm64.tar.gz"
      sha256 "948e2957b24b677707b5353a492df78cb51448b8ce750ab12005014197e12089"
    end
    on_intel do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.10/reblood-0.1.10-linux-x86_64.tar.gz"
      sha256 "03e1d837641513c4d6cca7518dad72d856f97c76937f9c2a18b26002ad2cf0ea"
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
