class Goovie < Formula
  desc "Pure Go terminal streaming suite for Movies, TV Shows, Anime, and K-Drama"
  homepage "https://github.com/G00VIE/Goovie"
  version "1.1.2"
  license "MIT"

  depends_on "mpv"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/G00VIE/Goovie/releases/download/v1.1.2/goovie_1.1.2_darwin_arm64.tar.gz"
      sha256 "970ede8941a973cbbaf3cea9c0606782a2dffcbcdf01b97a78269dc88fb2056e"
    else
      url "https://github.com/G00VIE/Goovie/releases/download/v1.1.2/goovie_1.1.2_darwin_amd64.tar.gz"
      sha256 "fb30d77e0b9de6f911baf10096edf734b63f59835facc43a7681c6a98c08199a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/G00VIE/Goovie/releases/download/v1.1.2/goovie_1.1.2_linux_arm64.tar.gz"
      sha256 "447d02850411b9c2dbce6413cc619dde377d2ee026f9afe1eaa4430f13047399"
    else
      url "https://github.com/G00VIE/Goovie/releases/download/v1.1.2/goovie_1.1.2_linux_amd64.tar.gz"
      sha256 "89426db6b0da41322e4de38557bf9d693b4460d7ce28f05e92ba4a33e8aa266b"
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
