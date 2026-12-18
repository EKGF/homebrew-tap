class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.4/triplify-aarch64-apple-darwin.zip"
      sha256 "473f19f849ac825d1d92ef4c801fc7e7cc36059896bf9671c4cfc5ecf0f1ad3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.4/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "8da2e110a1821f46ac4e389584ec3a4122c215b76758b6ac005f9544c9968b59"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.4/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "6ce170feceefd15819e1bd8e14719e585e71e2d63454e1e36b1d0c8ef22529ba"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
