class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.38/grapharch-aarch64-apple-darwin.zip"
      sha256 "34d9ae25dafed5c415044d2683e802be084bb578bf4c3ae127f5ac2d388ab617"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.38/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "39d247dbd559a97087adbfc43ee520c387efd25b4f7112d45232cfa7603f8043"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.38/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "29d24e007f7266fc70caffc6e3f3d8812991a290081761369399dfba79b54f7d"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
