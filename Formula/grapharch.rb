class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.61/grapharch-aarch64-apple-darwin.zip"
      sha256 "ab16a9bf0f238e0f017196201eed7f8abaab8e3e2911a7cc1a123a51f2aee299"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.61/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "22ab94e934d9e7846ef1851d7d9b32523af01255d68e39f31294555710500995"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.61/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "8c589155d9597a3a95444300f691122c9b36cc2451466907fef37705593fffbd"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
