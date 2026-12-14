class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.64/grapharch-aarch64-apple-darwin.zip"
      sha256 "166692dd3bb7c43cfc706c520bb4286f901d6eb4e6741943c4fe97a1e69d46b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.64/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "f1ead435d1e91cf20cfaf89e59c3fa23793ccfe4688d51b035abb5e8196bc935"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.64/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "703436d76140c39a1b03e96baf05b86a6420cffa2d21ff715669948d2e77ead6"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
