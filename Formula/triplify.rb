class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.32/triplify-aarch64-apple-darwin.zip"
      sha256 "ea8e6792b29b18320ccfc46a1d5ecd0c8aa8aa1dbf0e71b53d8194e26b5578ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.32/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "5778c8ed37dbfb55a99c8ab7977b2d775cf9f54914c5eede12e8be7c404e49a2"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.32/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "25e3b816e65806fdf5412d26e4dbf76e105cf9e93ccc2a53acd363790e06be1c"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
