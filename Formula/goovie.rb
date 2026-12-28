class Goovie < Formula
  desc "Pure Go terminal streaming suite for Movies, TV Shows, Anime, and K-Drama"
  homepage "https://github.com/G00VIE/Goovie"
  version "1.2.0"
  license "MIT"

  depends_on "mpv"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/G00VIE/Goovie/releases/download/v1.2.0/goovie_1.2.0_darwin_arm64.tar.gz"
      sha256 "13c87b8192367cb6fd523498f7ce521b9cc78d8dab90e510d175d9a0e62fd671"
    else
      url "https://github.com/G00VIE/Goovie/releases/download/v1.2.0/goovie_1.2.0_darwin_amd64.tar.gz"
      sha256 "2a05058b952cd17b9f6de78e623c48581cafb7e67535be2a0c298dbc75eb7f0f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/G00VIE/Goovie/releases/download/v1.2.0/goovie_1.2.0_linux_arm64.tar.gz"
      sha256 "cdbf8b29339c8f23071ef99b35d15de960ffd068d9c50e351caaff4ec5e0b5db"
    else
      url "https://github.com/G00VIE/Goovie/releases/download/v1.2.0/goovie_1.2.0_linux_amd64.tar.gz"
      sha256 "edc784b1e179cd46852483531f39241d4c93361e380f26163d2c141c5d22daa3"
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
