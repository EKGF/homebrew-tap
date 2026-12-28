class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.27/triplify-aarch64-apple-darwin.zip"
      sha256 "dff8a9732f968aedad0b1754c46a9d6c0a2771e187717806c35a21cd2343b150"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.27/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "fd0c330edcc347acb2c83758ca2dc9f3ae8eb680b5e45c3d1b4d6e318115a2de"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.27/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "f154e73b1b19ab43cda9ab348b3d7df37f4c523d1b0ab7b5a730c909de573d53"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
