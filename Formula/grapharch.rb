class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.86/grapharch-aarch64-apple-darwin.zip"
      sha256 "f5841b4b8bd6083020b55b1cd41bcd47c580be3d786b50f76915d620f94c15e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.86/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "f90123870c773a3c6f3190afc776c4dadb3e6a0fce01b4608bcc28ca84ad2478"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.86/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "376bf5c38a91bfcab5db4cb897ba50e014489b808804feb21179a878bff5edc8"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
