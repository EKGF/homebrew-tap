class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.52/grapharch-aarch64-apple-darwin.zip"
      sha256 "65d16d0a2430de9b7743d21aaf97dbb79e3b932cab3d4d85ec782df8e5048d40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.52/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "4636db90c1d0c1cecae44372139450ddbdb3ca0caaf0416e390e898891c8deda"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.52/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "5d299983f44aec9cb888803ccdd98c3afcc7e314357cc4c3861e5ca6e92f482f"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
