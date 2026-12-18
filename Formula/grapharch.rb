class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.4/grapharch-aarch64-apple-darwin.zip"
      sha256 "3a383a5305701859e72a830f399fd91401e6ed52f7d1878b1cd81847c3d17a43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.4/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "ede405e1e212cd39444c2deb2d9c002493709c4ce56c5343beac2a3de228f535"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.4/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "84f88b7a70e0b316cab21a66a7bb99dbf168bf2b1cb482bd72ddf10470784f59"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
