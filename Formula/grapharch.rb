class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.34/grapharch-aarch64-apple-darwin.zip"
      sha256 "ea8f0a7d93c3a57cf65193fbb2380a43dd9d3091ca01544238b67db26f674a39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.34/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "77e9c629ef9ae2fc33c3cd3df805b77a1d35d0f9ec9a6b2ef77c761352c167fa"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.34/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "b7a723c03db121a6cd445e1799656c2cab4c87de79af0f5d9925fd5600e182be"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
