class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.66/grapharch-aarch64-apple-darwin.zip"
      sha256 "0d4bd641908b76ad02ba85c608adaeefc8fe3813099aa16580ac2fad6bcea926"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.66/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "399c028270e502f41582f17abb517ee75e6787ca1b67698d8c46239ece511096"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.66/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "63a55900a7142ac8cf54eb12a076c3049a236e454b1ea790bf6827f1b389166a"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
