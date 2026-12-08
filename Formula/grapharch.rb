class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.59/grapharch-aarch64-apple-darwin.zip"
      sha256 "25f1d7badcd67aacacdce93133ee15ae89cf77d62ff289a991af724ae3c24c48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.59/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "95c76303915efc8cb486685d6f5ff876666169fd6e023c489d93f75c0bbcc9e9"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.59/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "20ed4e57639357963a8663abf98cf96048c58e30c90750be64b585fa112523a5"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
