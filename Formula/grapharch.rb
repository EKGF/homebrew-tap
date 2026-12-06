class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.54/grapharch-aarch64-apple-darwin.zip"
      sha256 "d7515e63ae10a55e62691c7173e67443c349326a8c5473e6502d2e44af487f9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.54/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "9cb99b35f5f8c47dcf647f3b278c95f377371c7fe259592863912336a603819d"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.54/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "2b4eaa8f78a78d8555d761557b645ebf5755f722abf70035262b9614315639d9"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
