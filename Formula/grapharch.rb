class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.2/grapharch-aarch64-apple-darwin.zip"
      sha256 "f29a628242f02c4cfd2714e17494ba2281de02dd9fd409ce2eb07f4b7850b5cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.2/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "d9f41aba0a1bc6e4c0fc24cc198ecabc03e79de6b803ea70472912cd014b6f3b"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.2/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "ce9cdb4880aad19b4b79e171d357eecb2e2dd25b59d76fc2d90a419670b2bba7"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
