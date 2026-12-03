# Homebrew formula for the getman command, for the tap fzn0x/homebrew-tap
# (Formula/getman.rb). Written for each release by packaging/render.mjs.
class Getman < Formula
  desc "Open-source Postman alternative written in Rust"
  homepage "https://fzn0x.github.io/getman/"
  version "0.4.1"
  license any_of: ["MIT", "GPL-3.0-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/fzn0x/getman/releases/download/v0.4.1/getman-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "1649dff5539b2dbc9a3d63fe3ea375f69d5b157d42e04c7e3894cb7966327274"
    end
    on_intel do
      url "https://github.com/fzn0x/getman/releases/download/v0.4.1/getman-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "484c6e207ff085248f5d9b002012b4ef70538a93360032a542908a40b2b2f8eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fzn0x/getman/releases/download/v0.4.1/getman-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a7a8d49be9650c366ce18b7f5bd908a0b5b9dc1e8d24d537230a3eca3e372e57"
    end
    on_intel do
      url "https://github.com/fzn0x/getman/releases/download/v0.4.1/getman-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b4bb69256755d8e62e44bb4e487d154d95efd7af6a47de32c6950a6b4fbd078"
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
