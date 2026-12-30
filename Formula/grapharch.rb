class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.88/grapharch-aarch64-apple-darwin.zip"
      sha256 "a93506d525e0d3ed8a5bc757a91fcbf8cce196ba389c82959207190c2b8927f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.88/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "58a92e87a756e4fca37bc499a0a2f39f1f2dcc46c9cdd68ffd807ae6e1bf7134"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.88/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "13e7798b680f0df09493de464781c915d3151954c75e4de07758a72cbe5cd180"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
