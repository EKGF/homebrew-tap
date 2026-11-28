class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.36/grapharch-aarch64-apple-darwin.zip"
      sha256 "db1c02f64e60608ae937f55c5c04254602d5aaef0f2f0b552481681482db98d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.36/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "b7c1649e3ee8aa4c0d29812445a054719a40a22b941e6ab6fb24bb0168eb3abb"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.36/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "9f9804a1c7653a8d781a3a3e3b9fe722f74dd065a518f2523fabe667f202af01"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
