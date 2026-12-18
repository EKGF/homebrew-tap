class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.5/triplify-aarch64-apple-darwin.zip"
      sha256 "276e7b4440497697b05680f2aa0ca012b9acf2cf1682a9f01795cb05c6513b5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.5/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "1caae70ce5621314bb13d6fe037e7a01282de23b63fec55fefd2101314643429"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.5/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "3afcb1164124b4cd0c72d159c58d5c32f22d1079bd582a55a03ed948829abdb8"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
