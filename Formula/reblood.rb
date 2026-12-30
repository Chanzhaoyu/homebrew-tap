class Reblood < Formula
  desc "Rebuild and restart Blood applications on save"
  homepage "https://github.com/Chanzhaoyu/reblood"
  version "0.1.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.4/reblood-0.1.4-macos-arm64.tar.gz"
    sha256 "cef2bb24380790436334124d9c398032fcdcd16d83c058f96171d064e28e3d53"
  end

  on_linux do
    on_arm do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.4/reblood-0.1.4-linux-arm64.tar.gz"
      sha256 "5869452f325f169dcc8f7ff001df8655c6414bdd56876744517d845b5608564e"
    end
    on_intel do
      url "https://github.com/Chanzhaoyu/reblood/releases/download/v0.1.4/reblood-0.1.4-linux-x86_64.tar.gz"
      sha256 "c5a818c9a0070503f01d3262c565a384d94e02f620a40b5a4a4b0171c1065cbf"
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
