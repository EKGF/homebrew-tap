class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.73/grapharch-aarch64-apple-darwin.zip"
      sha256 "a3f6d15db5ec9db319969ec6cc9307dc73592142508307e16ab5504516fda71f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.73/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "f7fa0830204a4f993aa899188a7e014220a9d62b1e0191a5ab541930962a5c19"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.73/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "fd984951c1537270e2325de8cf3c7bf23c60cc84d858a005f2096e885e5b7c52"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
