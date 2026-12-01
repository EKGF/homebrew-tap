class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.48/grapharch-aarch64-apple-darwin.zip"
      sha256 "58970596bbee2cf2d3e93e65e94ab8db661681e2217aed35ccfbc078f08872bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.48/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "f3fdc76dd022396b7ca84b19a2c9b12dcf25cfc14b97a9abe5a63d128b3a7d0c"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.48/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "f79251e3d857f5d2f17911d5b72da4cbfb21f80e0c96dc02af95d379614cb4c1"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
