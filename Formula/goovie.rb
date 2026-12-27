class Goovie < Formula
  desc "Pure Go terminal streaming suite for Movies, TV Shows, Anime, and K-Drama"
  homepage "https://github.com/G00VIE/Goovie"
  version "1.1.3"
  license "MIT"

  depends_on "mpv"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/G00VIE/Goovie/releases/download/v1.1.3/goovie_1.1.3_darwin_arm64.tar.gz"
      sha256 "f64fac5d2fefa80e84eec0834c6c8a4865645a8d55f5a0da6ad3796877175fec"
    else
      url "https://github.com/G00VIE/Goovie/releases/download/v1.1.3/goovie_1.1.3_darwin_amd64.tar.gz"
      sha256 "f78c19d90acb77d4d6cb65ab8b084f90802a14bfec3aba7bab9061afe500a441"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/G00VIE/Goovie/releases/download/v1.1.3/goovie_1.1.3_linux_arm64.tar.gz"
      sha256 "c414ef71d8b71313c1f7c507589ff590f299f67c287e50e538e721ba8c8fbe3a"
    else
      url "https://github.com/G00VIE/Goovie/releases/download/v1.1.3/goovie_1.1.3_linux_amd64.tar.gz"
      sha256 "dc470b4c6e4e4e8b44a01ae0d462236a95d3109279633e42243e272fe71a6fb1"
    end
  end

  def install
    bin.install "goovie"
    man1.install "man/goovie.1" if File.exist?("man/goovie.1")
  end

  test do
    assert_match "goovie", shell_output("#{bin}/goovie --version")
  end
end
