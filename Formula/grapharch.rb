class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.59/grapharch-aarch64-apple-darwin.zip"
      sha256 "51331e65b9eda62320fa7c99ab076546509cd9c65e69e8b2d9612f5f43b49ee3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.59/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "30f708a16e22d27a4572dd2d9b781a0f7900cdb4d6eb542e255cb159cc114f84"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.59/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "bdb7bb84d8afbe9cbccdd710bae176b37f898c4b5097a78122e3bd911dba1be0"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
