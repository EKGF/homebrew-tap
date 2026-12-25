class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.28/grapharch-aarch64-apple-darwin.zip"
      sha256 "c90cd35acd2a74e8aea592604b5707b38617685b631dc8034617f99264bb0774"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.28/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "cc66c79422023ab5df1c3e43c04a0840122cffadc424a206d858db8fece6c962"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.28/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "9f97b04dc5c986533e84fb64959da6b1647585cd31968ff0f189de139768bc06"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
