class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.18/triplify-aarch64-apple-darwin.zip"
      sha256 "ba677ba54d6b58afcbbf690801ab110fa8a81a925a0f55759f37b68876600856"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.18/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "4ed60d58d1d8fbf14136e32ea0990234ab87eea1be20f6066df70632bae5be73"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.18/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "5b91754c31c6162205dad8c3f2497893700123ce703c632fd2e3e1b65b9db6ff"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
