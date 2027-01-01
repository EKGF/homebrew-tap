class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.98/grapharch-aarch64-apple-darwin.zip"
      sha256 "78a2d2914491971f729e9d916d7c33c29d69d4155f134de34c9d3a415f1aa8a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.98/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "9e594326e65bbd9f20a68d22d971b7a5a51a26cf59710f7f84b445660c575dcd"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.98/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "51ce7d508ce2cf8312c37d4100c1fd4be234da3097e10a98dd2eea582c272344"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
