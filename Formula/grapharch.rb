class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.35/grapharch-aarch64-apple-darwin.zip"
      sha256 "1d5b1cd2b5ed6046614404a0bcb90bc8bcb4be7a7ccd3011288008fef9cc92d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.35/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "1728bc453ef9bc0df0ae91cf753930d3759161d69adb81c5bc159df07535cb30"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.35/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "7aeb0df5056382b38dfd983b64447d136b09039ca24f03a8210a1b781e21bab1"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
