class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.77/grapharch-aarch64-apple-darwin.zip"
      sha256 "7b66766dd310360262148af2fb27284f2316bac17501682e7b324e6d8669aef7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.77/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "c8187810da4d6ddf4136c3fcc8010e973af91c4eb20676a57505522186619b76"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.77/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "ee61fd24810e7af210d8d2dfca0ba3491707e983ef5889d923811aae3d9dff7d"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
