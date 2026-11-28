class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.github.io/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.2.1/triplify-aarch64-apple-darwin.zip"
      sha256 "70e6453b5158318feb51eddebef4944bf2af98a03394dc083c9c460575d2e519"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.2.1/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "06455bac2ae581c935fe2e746bd3dff5aaa4603eae56a29435c094d2e6bbe81b"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.2.1/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "5c41e86608f9d6c6a6b6f4a6d639c19f7eb244e233e9f9f6d840e571db44019e"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
