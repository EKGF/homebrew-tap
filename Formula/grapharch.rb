class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.github.io/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.49/grapharch-aarch64-apple-darwin.zip"
      sha256 "b722d77c96dd4202d848ae36019429f88c2dbc0e5343f9de4c59394fc9adc1ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.49/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "1c44786325a4c6b2e9e5381b826f5601dec5133ca34a72a8959ac36add433917"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.2.49/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "96c5722cc3dc10258ad92f6ec81b3cf269728a78f66c2d4368832186bcb80ed0"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
