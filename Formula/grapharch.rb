class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.87/grapharch-aarch64-apple-darwin.zip"
      sha256 "e23f7aa244cd6036dc5a6e3a538b6ce527b355e088432630c94e96f82faf0b50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.87/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "813b660f3f55c1e7620b18ba0bbf50609d075aa83919dbbde8455716600f7de1"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.87/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "fd51c1d545c1f01b9b6ad15304ea7b781f2a6d9117947baa9216cae6b28f2939"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
