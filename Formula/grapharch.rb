class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.51/grapharch-aarch64-apple-darwin.zip"
      sha256 "63791e9e935d481e4d42613b97855c8113f33e62061a002890cd4dc60f5f4732"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.51/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "3304a4a8ee8b5e7244ee7ad7ab1129bf95f757ffc92637e8e8333986765ae132"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.51/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "2927dc9388baf6147c5849b845f058379466ee68e3be0dae70ca095f13e1d0b9"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
