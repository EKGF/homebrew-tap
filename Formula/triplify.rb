class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.31/triplify-aarch64-apple-darwin.zip"
      sha256 "a015b5ac9682c6bfe5e967706750827fc3f1b6e20f861780347af1b3d0679cad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.31/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "0893ee17b21e891b9a9e21c80f759106534fe98f2516cc47b712de889979fb07"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.31/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "a93f56e07c4ee18173bd5b13eb48a4ff4e221622451d1a07f3a6adfa4cd9bf06"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
