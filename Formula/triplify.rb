class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.10/triplify-aarch64-apple-darwin.zip"
      sha256 "ff176195182a245f04c07a335ef1ce5308d083bb0bf45d05b7a1af6f60d5a582"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.10/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "df9c05e5e56c1df8babc3214cade27fec28d2a6e286ececfa6a82667498c15bf"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.10/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "8f09a9e0c12d541f241eea4982d6a68ba684db96f718f65267875c0b36dda561"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
