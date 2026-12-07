class Fctl < Formula
  desc "Software factory for Claude Code: agents in sandboxes on your own machine"
  homepage "https://fctl.sh"
  url "https://fctl.sh/releases/v0.40.4/fctl-aarch64-apple-darwin.tar.gz"
  sha256 "38ddb6a3e9fc47173f10e5a8a0b7a6e8c1b0fbee5b1fc29032b2557e1b4b4145"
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
      url "https://fctl.sh/releases/v0.40.4/fctl-x86_64-apple-darwin.tar.gz"
      version "0.40.4"
      sha256 "e625f8e121a011b2f006b61638b478068651e882ede9093a88998d1490032e1d"
    end
  end

  on_linux do
    on_arm do
      url "https://fctl.sh/releases/v0.40.4/fctl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6fc57c829c09bf55b6d2ffb5c4ba73e576cbf0958dff2697b473792cbcbcb020"
    end
    on_intel do
      url "https://fctl.sh/releases/v0.40.4/fctl-x86_64-unknown-linux-musl.tar.gz"
      version "0.40.4"
      sha256 "97915a5cb38772fb92b952d5fec2764abdab63ea3ffc4730ad2f92e4f81511ff"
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
