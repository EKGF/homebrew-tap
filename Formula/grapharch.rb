class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  version "0.2.32"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.32/grapharch-aarch64-apple-darwin.zip"
      sha256 "9c56f788abb261f7232cc69db4e22c7c04a3318331f0b8d3d5ba633c0c613d34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.32/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "0afca7d0921f07d09fac73167cc2ddeea75385e8f17b60030a7fcf0de412b04e"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.32/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "b305fe7cf83c447ae5cda30f940b3a436a653d0450f03bec73e80fda54c4edcb"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
