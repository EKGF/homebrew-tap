class Grapharch < Formula
  desc "Publish documentation websites, specifications, and PDFs from a knowledge graph"
  homepage "https://ekgf.org/grapharch/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.35/grapharch-aarch64-apple-darwin.zip"
      sha256 "e0577aa7fb3cca6bbe949808e2fc9160cad2d64f9659efe0a22cf2bf25a6a2eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.35/grapharch-aarch64-unknown-linux-gnu.zip"
      sha256 "508ea55f70fbb134b4fd0113a80f85afb9113c85ba224fa540dab636b6ea434f"
    end
    on_intel do
      url "https://github.com/EKGF/grapharch/releases/download/v0.3.35/grapharch-x86_64-unknown-linux-gnu.zip"
      sha256 "619cce4d8727bba18c1e1f181b6419d645145e9020b5b70d736c7e18a76e5e89"
    end
  end

  def install
    bin.install "grapharch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grapharch --version")
  end
end
