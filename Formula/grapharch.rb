class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.58/grapharch-aarch64-apple-darwin.zip"
      sha256 "f96871d55814059c7415e6a8bac4893a32ec021911ad3b331e7b384067912af3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.58/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "070ae91a45fa5c12e96c4a1d2c3f4a2a95ea7d485236a4550f27f7db2afc0081"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.58/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "4ecc32c89b1fabc60cfdb92e88ef5e6e94aaf84a4b97ee1a8dc6b2754e9bf4b4"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
