class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.19/grapharch-aarch64-apple-darwin.zip"
      sha256 "39853f414f54f9d8b123580cb12694c85315ebf3239edf5f80eb80be527860d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.19/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "5fcba98cfb2377aecb5a2e3e35c7fea9a7d821b415bf08f37c3270f75f566531"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.19/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "8217d410215ebcbad7e85dddf9a8d9e0cd7aeb5cdcdad148185c578bfa6326d5"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
