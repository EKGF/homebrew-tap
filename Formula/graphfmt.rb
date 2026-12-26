class Graphfmt < Formula
  desc "Formatter for graph files: RDF data, vocabularies and ontologies"
  homepage "https://ekgf.org/graphfmt/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/graphfmt/releases/download/v0.0.2/graphfmt-aarch64-apple-darwin.zip"
      sha256 "9f2276ee23f78cf972124b6b0d61141573086c8ca773609173ca95ee271802aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/graphfmt/releases/download/v0.0.2/graphfmt-aarch64-unknown-linux-gnu.zip"
      sha256 "ce17a5e41d84b95aae52fe57f888d8fb284c76f08a4372a08d52204a70001529"
    end
    on_intel do
      url "https://github.com/EKGF/graphfmt/releases/download/v0.0.2/graphfmt-x86_64-unknown-linux-gnu.zip"
      sha256 "0a3e564d7638e309c9a699205fc2655df8d66203f7ee7079ce3ee22800274169"
    end
  end

  def install
    bin.install "graphfmt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/graphfmt --version")
  end
end
