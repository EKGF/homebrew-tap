class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.50/grapharch-aarch64-apple-darwin.zip"
      sha256 "1bc4ebd86a476ca5c53720b2e2dd47e920650490a9ac9994b97f4a8280a30437"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.50/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "b2707f98c80ea1fef503031a5035be4955ac1dae8b94837167dbdf7efb04d68c"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.50/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "b8897ea0f2ad53fdf52db5799e1ee1d9a365a3044c559816c067bdab92351efb"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
