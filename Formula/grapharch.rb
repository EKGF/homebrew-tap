class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.41/grapharch-aarch64-apple-darwin.zip"
      sha256 "46613b00bf3af18e2c760dd5214a101163abe964f1f363cb4be0ec60ce775bf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.41/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "e79f3eb47cefad4ee530b389e805960244e0bf7b53ade8da44e535b84df91436"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.41/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "ca2002494295488b97ab1eb445079c48afd82e4a2e83c69c67d97caca831f766"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
