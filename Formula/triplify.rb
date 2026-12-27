class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.25/triplify-aarch64-apple-darwin.zip"
      sha256 "e345b5ead1066014dd7e4876e781961412b834f119bfb490414540a0e0e64fde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.25/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "62cdf04cb22727892c5dee1d5c698335e938bd5ca3ab2e16d01818bf3ae9cfd3"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.25/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "0ae0fa58a1d88e76f12ffeb6e4e83e8e71f4fae0c8df370e5e37ec8df2cb9212"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
