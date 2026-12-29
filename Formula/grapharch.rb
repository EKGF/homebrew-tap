class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.84/grapharch-aarch64-apple-darwin.zip"
      sha256 "198d2ef57278a880523d3055a148847c6ae011f722bdb3c98aabe4cf4d2e15b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.84/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "d492a0a53243b1c8099ada2b92ae308b4f777dfc3e219f8b52902f68ce1905f6"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.84/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "653c91aee4aece37df4fd7e769022b77620056b8fee0c82e14d6b90a8346d086"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
