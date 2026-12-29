class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.82/grapharch-aarch64-apple-darwin.zip"
      sha256 "f63dfa28af302057f24ede531dc51d55e5bf7fbf9edc7ea3830eddf6945d3d1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.82/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "aea310cf55c346b2463d6b5e118b4537f6d03dada777291c7e6acca4168c5f04"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.82/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "2f5bf170f632fbfbf7b4648c8332dfb8a11be3c7df0fa14e4eec7a8f761de0ac"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
