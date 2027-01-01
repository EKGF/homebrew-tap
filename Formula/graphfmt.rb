class Graphfmt < Formula
  desc "Formatter and converter for graph files: RDF data and ontologies"
  homepage "https://ekgf.org/graphfmt/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/graphfmt/releases/download/v0.0.3/graphfmt-aarch64-apple-darwin.zip"
      sha256 "d3a9a5f73575d9266cce80dbb9259ea17d0b55aff8ed62ab2170314b5893c4c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/graphfmt/releases/download/v0.0.3/graphfmt-aarch64-unknown-linux-gnu.zip"
      sha256 "2e120b05ea45dc41d2130aa9529103570587e77d7d5bbaab08583297eb431e00"
    end
    on_intel do
      url "https://github.com/EKGF/graphfmt/releases/download/v0.0.3/graphfmt-x86_64-unknown-linux-gnu.zip"
      sha256 "1bc790af7786e3825c8ab41afbb2b6cda1bef2d2e908af47dd34f232ec5ecbf0"
    end
  end

  def install
    bin.install "graphfmt"
    prefix.install "THIRD-PARTY-LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/graphfmt --version")
  end
end
