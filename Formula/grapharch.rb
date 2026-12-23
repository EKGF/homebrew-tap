class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.20/grapharch-aarch64-apple-darwin.zip"
      sha256 "d295c877ba3947c081c8ac2683eb7f8baa3521cec6cbae676a688f5877008675"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.20/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "94a1e6e3ed0bdbb02e8b153faf616013103cafb59050e745c77f98a952be2535"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.20/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "ba1c1a32a313a3a330d8c1a81545f66126d36ad64a0bd4e32ceb25b48691ef5d"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
