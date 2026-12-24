class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.23/triplify-aarch64-apple-darwin.zip"
      sha256 "249fd9d07a5af6731e3b62d6ba70a87f1c5dc0b6b0d757731a6ffaae26c6fd3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.23/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "308fa988e3a198f3d2d2b50c3cd17c17808435276737b54a61c8c72dc4621eab"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.23/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "464b2b16c0548567aa9d1b8cf288d626251393bcddd98d04a4d8a586972ee5b0"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
