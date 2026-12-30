class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.85/grapharch-aarch64-apple-darwin.zip"
      sha256 "22bbf8f35d0bca691c35ff81b0305669144e81be825906c393b395c78703abff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.85/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "6c244b8a47c89e9f2ddd8b4f681d31155ef91be9f6f988d2a73a337c793b91fb"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.85/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "ed051b69e70d820c30b0fa9f3844c13a87c48851b820da309b4724a25bdfaea8"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
