class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.67/grapharch-aarch64-apple-darwin.zip"
      sha256 "a3c0a4dc3c056c987676a31ef8c992ac65bbc2114785c9f12028acaad9c9f45a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.67/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "b787672e5f8843bc72c8d98488ea1c6fa51a2956c23dfc9ca3bc1f78fc7d4e71"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.67/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "4b6dcfdd5ed81e7b96e6bc3c3998d0c6027d0cbef38869f82d77ed4d00fda74f"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
