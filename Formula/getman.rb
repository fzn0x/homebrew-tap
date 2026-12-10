# Homebrew formula for the getman command, for the tap fzn0x/homebrew-tap
# (Formula/getman.rb). Written for each release by packaging/render.mjs.
class Getman < Formula
  desc "Open-source Postman alternative written in Rust"
  homepage "https://fzn0x.github.io/getman/"
  version "0.4.2"
  license any_of: ["MIT", "GPL-3.0-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/fzn0x/getman/releases/download/v0.4.2/getman-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "cfc9d8ca97c67e0aedc6af2e931a0379ff8bf31a0a976aeed2ba4193ba539d5b"
    end
    on_intel do
      url "https://github.com/fzn0x/getman/releases/download/v0.4.2/getman-v0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "3057235b9fe7ccf2b1011fb13648a6492cb80eb1f06b819421bcb3d843750c63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fzn0x/getman/releases/download/v0.4.2/getman-v0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ebfe5224a9bce49d00c0ba5d3b583be4dbce534e2e3309e98e0d2f6a2e1df69"
    end
    on_intel do
      url "https://github.com/fzn0x/getman/releases/download/v0.4.2/getman-v0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "643f3bad8040fcd0febc4933584afa23096908ac0cffc0fac727caa0f0144366"
    end
  end

  def install
    bin.install "getman"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/getman --version")
    system bin/"getman", "init", testpath/"workspace"
    assert_path_exists testpath/"workspace/getman.yaml"
  end
end
