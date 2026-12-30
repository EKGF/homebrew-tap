class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.35/triplify-aarch64-apple-darwin.zip"
      sha256 "dad04e8f702b1fec6b9626e17bca300a6d7d760ee59edff1b82b8ff6a1c0241d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.35/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "664a4b2cbc15fbae4e0445029236f2f073b142d3b8e9c1dd26b0fd9b7b936e88"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.35/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "d6e49e654b0ab957d5abaff3adf2594070153b149d768cf440f941295728b283"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
