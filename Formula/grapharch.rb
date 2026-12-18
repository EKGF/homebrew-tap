class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.6/grapharch-aarch64-apple-darwin.zip"
      sha256 "7054669c4e4e4aa76a044129ed5e8737e61eebef132425c5e322e68748fe24d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.6/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "461297a15dfb0e72e2742390b1067da5bbcf52b207de9d5328bcceb67271df38"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.6/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "1f3d9801a360b6397a76cc7aa14aeded614a8d4b43b1b14cd83053e1437f3ff7"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
