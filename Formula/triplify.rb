class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.github.io/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.1/triplify-aarch64-apple-darwin.zip"
      sha256 "b037f95a0224dcc5fc80cafdff80dfafb8d2a3a07fecb486eb36a66d9957eab6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.1/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "6071edb87f3dcb238c60c9698829c7e2a521b7723d5f5d3d532c5ce3a8e780d5"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.1/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "df465073e9207b7c7b0c925deb978dc67e9028a00c3a0bab650a843a726a0381"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
