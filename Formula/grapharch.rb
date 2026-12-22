class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.14/grapharch-aarch64-apple-darwin.zip"
      sha256 "37e5aa3712c834e82ccb39e8740884379d6f2ff6a7f79d9e64f353be9e5db41b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.14/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "82700b4065a798fc6b87942dabc2cbf6606513da6f1466af094c59ce0df54f19"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.14/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "23d2d2bafb6692f355bb3c0ebb4cacb9b54ec99f67276677e7f92d7c8d7c56b2"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
