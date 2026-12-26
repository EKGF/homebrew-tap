class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.38/grapharch-aarch64-apple-darwin.zip"
      sha256 "87587161a4efe02fd27e8e2dccc9b530a7f6bda14734d2ce34ed8fd8051170dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.38/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "28596ba2552cd22b07a551a8adf666ba30fa4f26ceb877615c1b66428a135c04"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.38/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "31117a73b39cdd735ca97c9a15fe08f03ed8bd9f27b9b9b1de3c304857e276f2"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
