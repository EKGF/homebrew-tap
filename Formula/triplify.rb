class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.6/triplify-aarch64-apple-darwin.zip"
      sha256 "9c5157169b411d20429718d51b1eaaf3fa50ff2d21a602f2b1c24fe726e96eb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.6/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "8948cef6b60c0ce3d859414100593c1c2564186a8322aee0a4fcb75011bd15f1"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.6/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "bd1999869bb1b57a96185190089712ed10a1d73eab2a8da7f9182ac3b224f51f"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
