# For a new release: the version, then each sha256 from the release's SHA256SUMS.
# # Homebrew formula for maxicom, from the release's prebuilt archives.
#   brew install pierre-mollard/tap/maxicom
# Bumped by maxicom's release workflow: version + each sha256 from SHA256SUMS.
class Maxicom < Formula
  desc "Serial terminal for the console, in the spirit of minicom"
  homepage "https://github.com/Pierre-Mollard/maxicom"
  version "0.1.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-aarch64-apple-darwin.tar.gz"
      sha256 "c8144daa3a99d0dde7b1c319e46d82a55a9a1d6b1e92897382b557a933cbc8b7"
    end
    on_intel do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-x86_64-apple-darwin.tar.gz"
      sha256 "1f89932bfacec7f22b6b1b5ef676bb7d6a14b845949a33a0ad264c4c6a6b3b6e"
    end
  end

  # the static musl builds: no glibc needed
  on_linux do
    on_arm do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5f0a54dfbae614fcff0e4e714a4559ed975f2d9d988fc7dc4afb8e7e2acc919"
    end
    on_intel do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-x86_64-unknown-linux-musl.tar.gz"
      sha256 "68d41cf39ece2255638ae737d7a707758816e60755202ce764c6cc2fa9939285"
    end
  end

  def install
    bin.install "maxicom"
  end

  test do
    assert_match "maxicom #{version}", shell_output("#{bin}/maxicom --version")
  end
end
