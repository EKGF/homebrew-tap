class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.53/grapharch-aarch64-apple-darwin.zip"
      sha256 "94c2987119a7b2ee2d52c6eaefab84b6534eea5045a761d37dd6e77a686ab39c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.53/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "d1e4171e6fa456f60b83144f0cd715100acd616e17b5d5fa27d6210b0b8f88fa"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.53/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "f4d858d4b59d1ffe77f2007bc704baec7b81377ab5d38faff09ed09a40ac341e"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
