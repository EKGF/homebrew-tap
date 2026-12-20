class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.9/triplify-aarch64-apple-darwin.zip"
      sha256 "3236787d592fa51616570669d6c0afa62005466b604a746924a822790d113267"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.9/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "abdb48993c0fe03f7e142078556b7ebec13f6c7ebd3161656163c103a15dfe16"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.9/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "7470694e4703b5fcd5532fec94046f8e1a75d2cb36fc243790b45baaaae65dbb"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
