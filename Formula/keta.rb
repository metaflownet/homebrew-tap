class Keta < Formula
  desc "Check crypto wallet addresses for exposed public keys"
  homepage "https://github.com/metaflownet/keta"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metaflownet/keta/releases/download/v0.0.1/keta-v0.0.1-macos"
      sha256 "d4104ef7bccd25d4755a896084b43c6abbd8ecb81a9488ae434f064778f35934"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/metaflownet/keta/releases/download/v0.0.1/keta-v0.0.1-linux-x86_64"
      sha256 "3db755d4a4259544f94446f9972eba056f2960266c57155983a38a86d5797a06"
    end
  end

  def install
    bin.install Dir["keta-*"].first => "keta"
  end

  test do
    system "#{bin}/keta", "--help"
  end
end
