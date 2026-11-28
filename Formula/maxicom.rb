# For a new release: the version, then each sha256 from the release's SHA256SUMS.
# # Homebrew formula for maxicom, from the release's prebuilt archives.
#   brew install pierre-mollard/tap/maxicom
# Bumped by maxicom's release workflow: version + each sha256 from SHA256SUMS.
class Maxicom < Formula
  desc "Serial terminal for the console, in the spirit of minicom"
  homepage "https://github.com/Pierre-Mollard/maxicom"
  version "0.1.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-aarch64-apple-darwin.tar.gz"
      sha256 "47d53d7bbc8558571902cb0e515e12ac772688482c155f9fd43db8ce84234971"
    end
    on_intel do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-x86_64-apple-darwin.tar.gz"
      sha256 "891e6012626be1b0b5f04f16307c4d9094a3452b4ab31fce39b7bcd05f209dfc"
    end
  end

  # the static musl builds: no glibc needed
  on_linux do
    on_arm do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f3e25afa5fdba9a870af9ded82ae55097caf04223e1a2e0ef7efe6f5a6e4da75"
    end
    on_intel do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-x86_64-unknown-linux-musl.tar.gz"
      sha256 "37197426fe8ba90fba8975deb221c61e2c14f34fc15bd175db89959501a5f8dd"
    end
  end

  def install
    bin.install "maxicom"
  end

  test do
    assert_match "maxicom #{version}", shell_output("#{bin}/maxicom --version")
  end
end
