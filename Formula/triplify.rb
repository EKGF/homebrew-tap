class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.36/triplify-aarch64-apple-darwin.zip"
      sha256 "88a82f03f0300021051c40e5ded769cf3ad58f0ec03be4e701d9abada9b729e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.36/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "fbb4b8289d93f22e29815c6f4e768cab9cbded29117adc2545ab68ce5b012fb8"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.36/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "7d153a2d2180053d785e3bf36fbe8b5a34f656afcf0d08337bf02b9fca8399d2"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
