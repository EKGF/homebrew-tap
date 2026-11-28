class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.33/grapharch-aarch64-apple-darwin.zip"
      sha256 "d8c8232af7240e9441c9d2daff5288bb2023db0205bc4f2c42607ea1cc623303"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.33/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "1249720b4fb2b13d943dbeccb83fc97aa437c518c49d7dfd390c080cb6849ec0"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.33/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "eb2b4ecf69f0bdb7ac4a28745e9c0a3e53d0034925a0c36176526d92d0cb20a3"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
