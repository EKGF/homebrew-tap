class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.45/grapharch-aarch64-apple-darwin.zip"
      sha256 "ccd268c0f68eba1b6be9c75e598eb20811a07ef9b6fe15d9a933443a8602775d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.45/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "fee9157e81bf7e1c8ae2f2a14c62fe925f54ecdf06e1bc8e2e0e24382e5a9ce1"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.45/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "2d1679d434951ad5ffa4045e9a347464e81cd15cc7b81e6541bbd1d872e756f1"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
