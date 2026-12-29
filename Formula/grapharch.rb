class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.80/grapharch-aarch64-apple-darwin.zip"
      sha256 "bfb9b8a993d2597ecc3984864a6d71c72a41722240711ef9a1873289a97747c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.80/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "493be08c6453718b66d337b70fc5057354f807ecfc0aa3c887ee604890e6a6ae"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.80/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "d6642bd51b8ce9f6ffa66cd436cb2532c013292443c58800a392055f25b526fa"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
