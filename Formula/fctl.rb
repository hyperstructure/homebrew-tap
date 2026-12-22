class Fctl < Formula
  desc "Software factory for Claude Code: agents in sandboxes on your own machine"
  homepage "https://fctl.sh"
  url "https://fctl.sh/releases/v0.40.8/fctl-aarch64-apple-darwin.tar.gz"
  sha256 "79d8d6eae568ef7abd3201e91626a1409584c36999080c4600629bb9399590d8"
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
      url "https://fctl.sh/releases/v0.40.8/fctl-x86_64-apple-darwin.tar.gz"
      version "0.40.8"
      sha256 "cea86f8b8ee97bd513ecaea4d7fa55dc68b3a1b12d2828e6af88e0c5761e98d2"
    end
  end

  on_linux do
    on_arm do
      url "https://fctl.sh/releases/v0.40.8/fctl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7882778bfed8e78ec619b8ed7d6af71e48f55c922a6a78f18fd93de03441d772"
    end
    on_intel do
      url "https://fctl.sh/releases/v0.40.8/fctl-x86_64-unknown-linux-musl.tar.gz"
      version "0.40.8"
      sha256 "45c7c8dcf19514ccb779e69e83ddea31b4ad67427475097f85ff6b74f42cbd42"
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
