class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.24/triplify-aarch64-apple-darwin.zip"
      sha256 "1dd0d786bb772d0ac161390fccc951e1d54430477ab0625bc473cdfe134342af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.24/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "3369e35f2a488cc1c7fc55b764875699a33a4a513ff25f9a5728251fa3f61089"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.24/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "c93959f5288451e156b4b2e3816a129e5a3275e7beec8654990abc61c919c543"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
