class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.11/grapharch-aarch64-apple-darwin.zip"
      sha256 "6877f5c538b9148c8c4765c22457983bc50fc381f6de2750e0facbece83a6f4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.11/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "4896ad55622205d0ee3df595298083303c20968594c7821030c7c8fa5aef5629"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.11/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "d728a3496b8748765a29800c0bbd5800c93dd300abc99723a0f7ae22ca4e0a4b"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
