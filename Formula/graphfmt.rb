class Graphfmt < Formula
  desc "Formatter for graph files: RDF data, vocabularies and ontologies"
  homepage "https://ekgf.org/graphfmt/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/graphfmt/releases/download/v0.0.1/graphfmt-aarch64-apple-darwin.zip"
      sha256 "1435c08b6b35f24696e922248e2affcec34d76841b8414d0c180a0deff59d388"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/graphfmt/releases/download/v0.0.1/graphfmt-aarch64-unknown-linux-gnu.zip"
      sha256 "376d219425d5b132df1cf3ee419b3165a29be4ba4895a8f6661ebc149f863911"
    end
    on_intel do
      url "https://github.com/EKGF/graphfmt/releases/download/v0.0.1/graphfmt-x86_64-unknown-linux-gnu.zip"
      sha256 "22e5b584bffffc22b4687e1a5cd476d57f89b0d7b1198ee6e4437b6bbb1c7f9e"
    end
  end

  def install
    bin.install "graphfmt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/graphfmt --version")
  end
end
