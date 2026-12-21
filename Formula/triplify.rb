class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.12/triplify-aarch64-apple-darwin.zip"
      sha256 "376841ad8eebb2cbad3eeb00f4c571f760444cf8d695187e542f43c8c828dbbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.12/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "b8f51732355a9d780a1150e7f6c6a27a7764f2be7ab7d8ad6473c02ba649cdc9"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.12/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "244372f8d90e22952a1e5c08b872c5249ba1cd6c43b665884442f937f83720e3"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
