class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.92/grapharch-aarch64-apple-darwin.zip"
      sha256 "757d291e53354cf7a8e35b08179ae68d860cdac43bcd1e35066a3791fc1e9f17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.92/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "ee32d47b3b4162de3e0078cb205d4e44edcb6460845bb3bd2d8da2075a19de30"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.92/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "bc2d9507e92c77d15b52513d958a1e3a2a69f8d7dff5bff5c5ad3ad3f07f7e73"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
