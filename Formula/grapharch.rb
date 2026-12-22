class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.13/grapharch-aarch64-apple-darwin.zip"
      sha256 "58e76d8829642b41563719bc51bac762255e91bfe63ed6efd67919b75a21283b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.13/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "498d31d6f643ebb5ae24c7194f553ce390be1b04ddb2f62dda008c29eb0cef8b"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.13/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "695c32dfb0e7b2d8cf929fcbbf6655b193685bda57e07d2e20a19aba692bc153"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
