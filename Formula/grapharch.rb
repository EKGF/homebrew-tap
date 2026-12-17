class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.3/grapharch-aarch64-apple-darwin.zip"
      sha256 "66d6c9c16c6ccbac82ad66afca3c95026e4b8e7f790d4088f729ca3a57bc61d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.3/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "3ec3968191f3295a12ae2f15dec23bde66db36bfe5d314fd5dd0a43357b0d97b"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.3/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "182cae9dc616c1f7f52e5bd08e7c2511310a3f61bf150f2331334eaad5438a03"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
