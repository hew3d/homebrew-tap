# Rendered by scripts/dist/render-packages.sh from the assets of v0.10.0.
# Do not edit by hand: the next release replaces it.
class Skpwright < Formula
  desc "Reads, converts and writes SketchUp .skp files"
  homepage "https://github.com/hew3d/skpwright"
  version "0.10.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/hew3d/skpwright/releases/download/v0.10.0/skpwright-aarch64-apple-darwin-v0.10.0.tar.gz"
      sha256 "e0524f790e7d47332c4942c61bee1495e38a59a28a547f402ebfeb0260eacc46"
    end
    on_intel do
      url "https://github.com/hew3d/skpwright/releases/download/v0.10.0/skpwright-x86_64-apple-darwin-v0.10.0.tar.gz"
      sha256 "c04e8938b6df1e550e085319602f153b083e070debb2dbbc8ae2e618fec9cf71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hew3d/skpwright/releases/download/v0.10.0/skpwright-aarch64-unknown-linux-musl-v0.10.0.tar.gz"
      sha256 "08a279f1ff27422e741ce24fbc31cb1ccfa1d9b2a864254f236f4ec44a567977"
    end
    on_intel do
      url "https://github.com/hew3d/skpwright/releases/download/v0.10.0/skpwright-x86_64-unknown-linux-musl-v0.10.0.tar.gz"
      sha256 "a1576b9cd11ddc8ac64aed336c2b319fd9300c43dabecf928f006e061309db5f"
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
