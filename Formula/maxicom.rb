# For a new release: the version, then each sha256 from the release's SHA256SUMS.
# # Homebrew formula for maxicom, from the release's prebuilt archives.
#   brew install pierre-mollard/tap/maxicom
# Bumped by maxicom's release workflow: version + each sha256 from SHA256SUMS.
class Maxicom < Formula
  desc "Serial terminal for the console, in the spirit of minicom"
  homepage "https://github.com/Pierre-Mollard/maxicom"
  version "0.1.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-aarch64-apple-darwin.tar.gz"
      sha256 "322476b817a2cf20da3ad81826f4acaaa4726c5bc39453b1617fafce125e2def"
    end
    on_intel do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-x86_64-apple-darwin.tar.gz"
      sha256 "6230a634e99b9318c8fed97879d5a09aa837540bc635108853c774b72e2152ca"
    end
  end

  # the static musl builds: no glibc needed
  on_linux do
    on_arm do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6143e15cd54d78804bd39cccd8ee4f45b4c2e31e2d6fdcf2bf9c084f9f91fdef"
    end
    on_intel do
      url "https://github.com/Pierre-Mollard/maxicom/releases/download/v#{version}/maxicom-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d4715b557f5adfc37a5658d392f1b20375c42f7b8a7d826e34ce11bd1b6e1f8"
    end
  end

  def install
    bin.install "maxicom"
  end

  test do
    assert_match "maxicom #{version}", shell_output("#{bin}/maxicom --version")
  end
end
