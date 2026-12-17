class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.2/triplify-aarch64-apple-darwin.zip"
      sha256 "79fc289a07be3a03de951e25a38a0dd15618f49daf3a580a9b939cf2627a1431"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.2/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "2a102220dfb8ad8eb0d208ddd9a404709c225b5be6ed92343d5bd4fcaf977450"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.2/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "2a88eab52e4a080447ff6606771e35b1e40945cd0b0af7c88c551323c21590ea"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
