class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.7/grapharch-aarch64-apple-darwin.zip"
      sha256 "a002d3fbbf41b73fb57887352a063b60dd8cb5139b24bed6108ed6a0e0ce390e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.7/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "df39188137aaa24dc751ddd1a58b9f53e917b2c6edc93f7194c23285d663a079"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.7/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "e3f7472a79ee580210159e55c65244a0773fe55e886413e9a2f22fe615b379e9"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
