class Fctl < Formula
  desc "Software factory for Claude Code: agents in sandboxes on your own machine"
  homepage "https://fctl.sh"
  url "https://fctl.sh/releases/v0.40.1/fctl-aarch64-apple-darwin.tar.gz"
  sha256 "732251edbcb1d5ab74a3260f080d70465bcc5a627d4d820923eb5fe2c58271c1"
  license "MIT"
  # Intel Macs got 0.7.0 as version "64-apple-darwin", which sorts above every
  # release, so brew upgrade only replaces it under a new version scheme.
  version_scheme 1

  livecheck do
    url "https://fctl.sh/releases/latest"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  # Homebrew scans the version from the URL, but in the x86_64 file names it
  # finds "64-apple-darwin" or "64-unknown-linux-musl" first, so those set it.
  on_macos do
    on_intel do
      url "https://fctl.sh/releases/v0.40.1/fctl-x86_64-apple-darwin.tar.gz"
      version "0.40.1"
      sha256 "aea97d8d95da4e71db2d73945ca7fcfe0e60f1700bd0e556f6a46cc8dd8e9612"
    end
  end

  on_linux do
    on_arm do
      url "https://fctl.sh/releases/v0.40.1/fctl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e636d8287f159d278e8426c14e558840ba52e3171cc9b12786f0d53cbe1cb158"
    end
    on_intel do
      url "https://fctl.sh/releases/v0.40.1/fctl-x86_64-unknown-linux-musl.tar.gz"
      version "0.40.1"
      sha256 "40b5abb4e566164452b1ef34d0b16e4624e7dcad7ca34c0e12a83c2ee66b1e04"
    end
  end

  def install
    bin.install "fctl"
    # The archive also carries the Linux agent that sandboxes run, which fctl
    # looks for next to itself. On macOS it isn't an executable Homebrew
    # accepts in bin; fctl downloads it, checked against its SHA-256, on first use.
    bin.install Dir["fctl-agent-*-linux"] if OS.linux?

    generate_completions_from_executable(bin/"fctl", "completions")
  end

  def caveats
    <<~EOS
      Update with `brew upgrade fctl`, not `fctl self update`.

      Next:
        fctl login app.fctl.sh
        fctl host install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fctl --version")
  end
end
