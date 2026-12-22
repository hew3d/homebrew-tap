# Rendered by scripts/dist/render-packages.sh from the assets of v0.8.0.
# Do not edit by hand: the next release replaces it.
class Skpwright < Formula
  desc "Reads, converts and writes SketchUp .skp files"
  homepage "https://github.com/hew3d/skpwright"
  version "0.8.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/hew3d/skpwright/releases/download/v0.8.0/skpwright-aarch64-apple-darwin-v0.8.0.tar.gz"
      sha256 "becf1898c3c651c6e444ca0d40a4ceb6076eecaf2b869e4add03dfc88a069a91"
    end
    on_intel do
      url "https://github.com/hew3d/skpwright/releases/download/v0.8.0/skpwright-x86_64-apple-darwin-v0.8.0.tar.gz"
      sha256 "15696c86ddba8c47b8c70927324d3e38384fa4f504c9bdfff0127019d766758c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hew3d/skpwright/releases/download/v0.8.0/skpwright-aarch64-unknown-linux-musl-v0.8.0.tar.gz"
      sha256 "96aad9dbdf92df57890eb08c8c98acd0bc01d05f58774de1edfcc2ab2453b75e"
    end
    on_intel do
      url "https://github.com/hew3d/skpwright/releases/download/v0.8.0/skpwright-x86_64-unknown-linux-musl-v0.8.0.tar.gz"
      sha256 "a417647f06791dbfc04df2a0451303e2d1a73e39b4ef62e49a771f06a555816c"
    end
  end

  def install
    bin.install "skpwright"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match "skpwright #{version}", shell_output("#{bin}/skpwright --version")
  end
end
