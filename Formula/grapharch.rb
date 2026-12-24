class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.26/grapharch-aarch64-apple-darwin.zip"
      sha256 "9f2918ca3417e65982707987f0f0dbcba38ee80fe5345d51724ed1b95cbf14e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.26/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "0bfc8dce1b212a38a7394de99e8c2290ca9900add733256c112e563d8d128ef0"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.26/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "b2f4abcd8f898f36d9f66c0892cfee6c5b62c8cdac7821f84b176ef5db75adac"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
