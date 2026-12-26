class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.37/grapharch-aarch64-apple-darwin.zip"
      sha256 "fd8d3f5aa9b5741b59c72302505ad0ba963aa9d0977d786b3a1d9b04a8f1e26f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.37/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "c2a5390263034d7e4fb6bdcfca39bb91db43b8b133d0ae1f286524ec4f1ba0f8"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.37/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "799abf05de04d9ecc23dc56fa189906ae5ce1186b8c343746e58f7d92988dd3c"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
