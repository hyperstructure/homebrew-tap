class Fctl < Formula
  desc "Software factory for Claude Code: agents in sandboxes on your own machine"
  homepage "https://fctl.sh"
  url "https://fctl.sh/releases/v0.40.6/fctl-aarch64-apple-darwin.tar.gz"
  sha256 "913cc08f181f37beb84ee2a999bd8512bc5d47809050b2e169f7608f749269be"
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
      url "https://fctl.sh/releases/v0.40.6/fctl-x86_64-apple-darwin.tar.gz"
      version "0.40.6"
      sha256 "dfede6d3f49aa5a1c64ef946c3daf5e538c0b39818ce8c9ec963f20d31896a88"
    end
  end

  on_linux do
    on_arm do
      url "https://fctl.sh/releases/v0.40.6/fctl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "30d342378195137229efa82bc5fa58df4b9118fed45e277073250efd52522459"
    end
    on_intel do
      url "https://fctl.sh/releases/v0.40.6/fctl-x86_64-unknown-linux-musl.tar.gz"
      version "0.40.6"
      sha256 "22e1e79b5c894b0c2eab8ace941abb8d64a7d81f7ffd34145dcf3d6b72545826"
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
