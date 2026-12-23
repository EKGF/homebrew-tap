class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.20/triplify-aarch64-apple-darwin.zip"
      sha256 "edbf2aade01168baa4b8b4b86009d532835a13476f322f9435c83153d4e21ca1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.20/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "516230f62fa5fe86f6348b77dad95df4306f7475f7d9e8ddc6ba6475c6214dae"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.20/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "ab2db5ca635429e5955277af496e1c603153c640253b33f9735df4e409077a38"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
