class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.89/grapharch-aarch64-apple-darwin.zip"
      sha256 "a0744cff93239794a9b6efe6cb1807cefc6b2bd5d99649015ea0083b0c61ac9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.89/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "cd826ef4e1646fd3d3435d466feb373f9b1aa224d07bd1211d7c94838e396c46"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.89/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "0084be702a0306b3268d6d0895e07bdd91df6ef0ac8c0180f2e61f8318076cfc"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
