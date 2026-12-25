class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.29/grapharch-aarch64-apple-darwin.zip"
      sha256 "10dccba87b0925a1deb28e3d0dbafc63c2448eafc0345cc46c8e0f8fba93bc1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.29/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "f28dab425d741997f45d318d16269d221702334751d82d5333a1e51a863c23be"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.29/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "4dabe142a454db463e180404f3ee59bc00df4534a3c79e7f0983b3ff2f0fe2f4"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
