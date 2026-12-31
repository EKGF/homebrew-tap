class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.97/grapharch-aarch64-apple-darwin.zip"
      sha256 "01a5a2041b9c974cff41726271f83afcd4b140355c9be487a71d278b430cd078"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.97/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "3410bebfab78a56b40ba873b9fcab6fd26278588f7f3ec860a0d8418bfaca525"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.97/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "faee42dea0a83e95f18c3da6dff52b238c2607bbd7c311c627c88cd935527cf3"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
