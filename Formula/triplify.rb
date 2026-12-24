class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.22/triplify-aarch64-apple-darwin.zip"
      sha256 "e7193901b327072be247049272341465cb262e8ce82beea48dfa4af2078f2db6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.22/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "514504f2ed3f667fdf713dd3fc3a373bc4e016df9b3e14acff241a112bf3a1ee"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.22/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "def26a5af5c60838699c67d9c2758d2383349ebafe5055e7c3c72cce68995b08"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
