class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.github.io/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.2.2/triplify-aarch64-apple-darwin.zip"
      sha256 "b596db25f4432e7ba976f4c03e7a7ce5bc21cfba59dc285e950b88a95c59cc1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.2.2/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "518e1311fc82e20997f2edc99c0ee928c0f965166009e70e93bbf0208af118d4"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.2.2/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "e9156d70b08be5e60b8a738b592ed0d3e682ec3672bc90b17ad280f7e8255980"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
