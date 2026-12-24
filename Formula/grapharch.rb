class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.27/grapharch-aarch64-apple-darwin.zip"
      sha256 "413ce28253bac313df6535bc9e72244d25cf59e4c88941b2f4cc57671399b7ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.27/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "5e253cc12e9d474a5b559852577e35c8af4adec403eaf050ecc5b107d86fb54f"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.27/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "375f265859b7eb756898b07179d8d5a1991880ee73dba66ee5e303e40ddd2c06"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
