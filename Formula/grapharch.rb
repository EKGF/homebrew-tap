class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.8/grapharch-aarch64-apple-darwin.zip"
      sha256 "321d983725bb47aa664acb9c1845b3707b9c87eabd0967e76c08080056c5fb5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.8/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "2f03456171f1be33a78d73ca962664a7febdb180a7bebbc6fc1b8db1ad1f8eb2"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.8/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "4b64222c0ab9a96fe3c24a420cb9953295b2f1e24e6a3f5539f85bf0a95aa743"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
