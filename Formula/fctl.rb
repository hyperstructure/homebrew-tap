class Fctl < Formula
  desc "Software factory for Claude Code: agents in sandboxes on your own machine"
  homepage "https://fctl.sh"
  url "https://fctl.sh/releases/v0.39.0/fctl-aarch64-apple-darwin.tar.gz"
  sha256 "c1be1001d0baa7406ac3f0e2614bab2ccda6acca833aca69a18456e0c7f68685"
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
      url "https://fctl.sh/releases/v0.39.0/fctl-x86_64-apple-darwin.tar.gz"
      version "0.39.0"
      sha256 "e3f7065b340c68a793feb384717f42f62db63c5f229d4dd6beb1e9aee43dd99f"
    end
  end

  on_linux do
    on_arm do
      url "https://fctl.sh/releases/v0.39.0/fctl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a4900336341e6ac45654d50437d1a91ef169b264949e99b00981e655db1b60fd"
    end
    on_intel do
      url "https://fctl.sh/releases/v0.39.0/fctl-x86_64-unknown-linux-musl.tar.gz"
      version "0.39.0"
      sha256 "ec3780879d65ddda27282b56c7974fb1be56c85fa9673d1bb17d9db3a93de0dd"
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
