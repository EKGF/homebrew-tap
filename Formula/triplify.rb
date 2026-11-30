class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.github.io/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.0/triplify-aarch64-apple-darwin.zip"
      sha256 "9565114e9876896c044849ae505463e5910591e2a8dd3442f5f03dadd7dcd0f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.0/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "0329ff28deab70b8e7cb2cb340e4942a5a039c475bbc1c88e425f59b1d718eb1"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.0/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "e0f79c8a4c6b99cc936818fcbf1002e675c5a1a5d46b89b467e4cd69ebf9b76b"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
