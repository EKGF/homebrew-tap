class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.15/triplify-aarch64-apple-darwin.zip"
      sha256 "e95051fd9ed81abb316f81e290822e470e074b35af9f98d507b653aa496f61d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.15/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "a088bacef5f3ae516bdfb0f3a82d19e775ea4b09b03dcdae11e04c15abc72c02"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.15/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "5c0c254fee4745acdd0de53c603e514bfe51587f2fc003147200eeddad085868"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
