class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.68/grapharch-aarch64-apple-darwin.zip"
      sha256 "01272856946aebc7b803254c26b67b7143fcbab33856161712c8aac9efefb73f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.68/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "328559a63448cf737441085805cd3aac7ef0215e2dc223e9b4409751068d0b35"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.68/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "eb4ed2b9dc27f88f6c8e42889a0186f79a6f33f90df83f208481352d67b073e9"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
