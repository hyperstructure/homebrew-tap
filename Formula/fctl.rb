class Fctl < Formula
  desc "Software factory for Claude Code: agents in sandboxes on your own machine"
  homepage "https://fctl.sh"
  url "https://fctl.sh/releases/v0.40.7/fctl-aarch64-apple-darwin.tar.gz"
  sha256 "b6675508d63cbfaf594e80d10183dc9a272d24d2889cdd075d95defe750a6258"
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
      url "https://fctl.sh/releases/v0.40.7/fctl-x86_64-apple-darwin.tar.gz"
      version "0.40.7"
      sha256 "5d8abe0a8763ab06df994b8836e6a150cd57a5bf1d3a458fea2609161022fe8f"
    end
  end

  on_linux do
    on_arm do
      url "https://fctl.sh/releases/v0.40.7/fctl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "07709287c78dad12403e0d31ca69f27af0cf82e948a2890b31872f8ca647f7a4"
    end
    on_intel do
      url "https://fctl.sh/releases/v0.40.7/fctl-x86_64-unknown-linux-musl.tar.gz"
      version "0.40.7"
      sha256 "37c3abba3d839b59d15792721d7d4fd12b8886a7548215ffbc1109183d65ad9c"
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
