class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.96/grapharch-aarch64-apple-darwin.zip"
      sha256 "5a38e85963409a349b93925c6a55992d363c412f12926e5359a63ba5612d198d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.96/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "419f95fdad2d4b92c938908895f6e397846b5927570b9e7d7bef9c21bc045fe1"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.96/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "5c67506b15d134d58a1fc29b14acd4e0c03a00c8879384dde7bbe1381508a28c"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
