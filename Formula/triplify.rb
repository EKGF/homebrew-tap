class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.17/triplify-aarch64-apple-darwin.zip"
      sha256 "1baaa462077885e7ab2458224e2504dfc1fb95365514f00a528a12052169abf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.17/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "94a89b50dac692778c67e3fdafd163fd4e0a0d8e248e4b499c3503d2dda3aaa9"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.17/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "be5b63f00f802bd2ce27e4524a7ef88b9c0658cb3749db2283257c8eba5b8624"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
