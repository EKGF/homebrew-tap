class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.58/grapharch-aarch64-apple-darwin.zip"
      sha256 "c5548da41b26212a6c3c37779a165b0a9bb5c9b781b716e65bd82d6f136ff775"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.58/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "abf8a9449c1f28bc2bc4473fb576ba9304fd6caa9a3271b1f2ce91e3e90d07fe"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.58/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "31f1fc31b466c8188dd7dbeb938a7271fd6c7943ea850c7c19292d339d317c9b"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
