class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.81/grapharch-aarch64-apple-darwin.zip"
      sha256 "e7c224cacc41a420b3a84c0db9f059fb2d9edc9ff2eb3010b6161f5491d93b9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.81/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "6fa07a6fc9a8b7f9e76659a8f23ed36eee9fce2831b27136695b94a6b7c21e88"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.81/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "955920baa7b37d99535521f49aee2d9be51a4700d9c2ab245021f88e65bbfd69"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
