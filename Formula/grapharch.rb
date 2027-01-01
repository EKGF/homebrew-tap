class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.100/grapharch-aarch64-apple-darwin.zip"
      sha256 "d2e9b0042bc6c3690a21841b53ac0ab9441efdc8a0383c09b8de07a5cdffaf42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.100/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "e6211adb612458e8345b70c0de8d5d93181adf7ef2cb3c866684f1cc1d926859"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.100/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "ffe3a97613f36130e8e526eab9a6096c546c77b1a46a8f0377e632a8d3c5a330"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
