class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.39/grapharch-aarch64-apple-darwin.zip"
      sha256 "5737e7b3e4cb1b29964e78667f66d907f49bb158b7b0bbbb98da7d02dff0742a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.39/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "5390f9185e0d147eaf2466d8f3de726eb1245772d557da2cdf862a74a55ab9fd"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.39/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "a3b5c1a493529d3d80c1b97956c6b121e095774cd08722d9519812e6a16e7456"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
