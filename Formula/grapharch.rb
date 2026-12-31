class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.93/grapharch-aarch64-apple-darwin.zip"
      sha256 "9ddce6a402e0b93a298189ef1c4d8af6a0bfe274437d4bc63c76d485d2144842"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.93/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "9adbbcb9dbf1bb5cf44f87d7625487b3c17a3157ac44e33503ed2199516a35bd"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.93/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "e29bd7450c02d2c1148a4790d8b56d40be8283aea2e247e569474075de908cc0"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
