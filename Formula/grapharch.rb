class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.62/grapharch-aarch64-apple-darwin.zip"
      sha256 "9091607a42ca9cd2bd0551d76c5ee9c796ad59f2cc2774b89f87cb4682ba929b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.62/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "9a27a07d838a7b66022463c87925b9d5b8ea31a8d07d8d69f35fd054f8d686c6"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.62/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "a8ea55bdf63cde141726a56c1dc014761e649942b0b801ee056ace348f84f8d5"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
