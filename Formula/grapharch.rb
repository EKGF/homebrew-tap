class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.91/grapharch-aarch64-apple-darwin.zip"
      sha256 "65cdac59942c02a2959e1c1755de406735ff9656fe723b0d202fb670a87f53ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.91/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "ad6a84be7e3403394c13fda2b03f1b2e547f6988c4af7b479d5d65648981ba12"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.91/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "bcdff22351eec4d62d2be9aa3a3ae32f84bc5ed9c649b81511d3ea6e504d5fe4"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
