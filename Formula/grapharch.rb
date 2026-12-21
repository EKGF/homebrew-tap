class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.12/grapharch-aarch64-apple-darwin.zip"
      sha256 "b971c6f4f461ed6bea3f9e0e319a726665ceb3d4f28fa326badba137bf9c5cef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.12/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "038c2ca802a30e16c78d2297b04a4389b72d07e38c5c31e6ee2a0ee93372ab05"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.12/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "02425ec54f6d5fde9e90b30ed526346a2bedbe98da2bdda00bf1f7e717488bba"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
