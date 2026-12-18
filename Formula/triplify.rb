class Triplify < Formula
  desc "Turn CSV, spreadsheets and Parquet into raw RDF without mapping"
  homepage "https://ekgf.org/triplify/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.3/triplify-aarch64-apple-darwin.zip"
      sha256 "eeaf43b49e6c6026f979933ed3b71f882df09bc9b2a8a011336d4e0a307e8ba0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.3/triplify-aarch64-unknown-linux-gnu.zip"
      sha256 "a32424107a994933a02c714dcd982751b0bc20183cb5d5dbc05045273d8d3bf2"
    end
    on_intel do
      url "https://github.com/EKGF/triplify/releases/download/v0.3.3/triplify-x86_64-unknown-linux-gnu.zip"
      sha256 "1f6f4571fc2ff594bf90d3d9083c8c3160357c23cecddb38ef975cbf26ec4a46"
    end
  end

  def install
    bin.install "triplify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/triplify --version")
  end
end
