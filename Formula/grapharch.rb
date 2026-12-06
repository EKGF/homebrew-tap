class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.57/grapharch-aarch64-apple-darwin.zip"
      sha256 "1fd684f061bd90ff0b09f6cbc66c1583615ba7589f7edc1661c6e48e46fc2a06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.57/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "feb31d9ccbc144433dd5dea6a1a5d23368f2fc582d101d59350665a57acbdd83"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.57/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "dd10c3c4f42982449fc9c4d99c31de64998ae0dd8f84c2fb7e5c7b2b7e07c5bf"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
