class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.83/grapharch-aarch64-apple-darwin.zip"
      sha256 "81e7f3e913a1c7a94c02c0fab06682d1db480c5487b14bb7b9a143d35ba97334"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.83/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "75fa98871bb3fa4e5f232de920987f4c2a4d24880c203a36a3d574658f200c15"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.83/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "4fa8ad0d47e867a246d52f89d509a057a817105b461584493c4c1b0df57be1d4"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
