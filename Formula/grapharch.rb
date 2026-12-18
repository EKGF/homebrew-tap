class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.5/grapharch-aarch64-apple-darwin.zip"
      sha256 "36549a3869f1074be5acd80a108919ad89202b3c749e91b0e5c5667dee6ee5e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.5/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "12d7826fa69c9545006646027ef2d1633e0b35a6f275fbdef5bdc7790a1c4d56"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.5/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "406c2a4db06c39bedd15c400e8c95bd6de8b60a0ac284afcd98e78b2d78c3ee7"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
