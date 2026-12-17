class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.1/grapharch-aarch64-apple-darwin.zip"
      sha256 "331f99445097fd1119de98e752fadb68f87c962b49f422869ae251400e27aa12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.1/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "733db08fbed256bbb10a10c7f355cede34bf4879ee722e6ca210d96191a0cc93"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.1/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "10eeb3beec84c94df711d5534a54321da70a0e7de043e1000c7d24a1d1dade82"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
