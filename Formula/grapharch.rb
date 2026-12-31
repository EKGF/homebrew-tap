class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.95/grapharch-aarch64-apple-darwin.zip"
      sha256 "a6db9e3c119e3691ca4ac6170609046261a4f8736ec771fb42f10f9aecd5ad5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.95/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "e498e7df9ebc7c99119df413287d1278cf2fe995dc8c1dcbc21c417286a46f43"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.95/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "2c049561622592582693a71d98b678ae0bcd6aa495b69f200ae2322484b2e66f"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
