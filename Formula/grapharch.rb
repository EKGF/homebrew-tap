class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.60/grapharch-aarch64-apple-darwin.zip"
      sha256 "4efd710f5d468cebe407656e9eb130ee77c4916e9876847278a61a2fa75d8d61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.60/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "5839148cea676c62c4294dbcf2fa425bc085fd089e91c863fa9aee37c5ad3bc4"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.60/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "7c59e636baaf9c6fa6633e523d672c9a86be9612c638eb68b1c9e5af8c2c8197"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
