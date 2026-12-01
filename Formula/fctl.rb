class Fctl < Formula
  desc "Software factory for Claude Code: agents in sandboxes on your own machine"
  homepage "https://fctl.sh"
  url "https://fctl.sh/releases/v0.39.1/fctl-aarch64-apple-darwin.tar.gz"
  sha256 "9f42e709c38bd2f6f3ce317ec33c8845c34199d0eeb289ab80be88cfd4e5619e"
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
      url "https://fctl.sh/releases/v0.39.1/fctl-x86_64-apple-darwin.tar.gz"
      version "0.39.1"
      sha256 "e9bd05a87b74b9e5acda9cfb9862ac938da8aaa70114f9c48e13d3c53d2df741"
    end
  end

  on_linux do
    on_arm do
      url "https://fctl.sh/releases/v0.39.1/fctl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "362671eb73e8587e50d3296b62afd0563ff3869c9d8b529dda0fc5bcc31aaabc"
    end
    on_intel do
      url "https://fctl.sh/releases/v0.39.1/fctl-x86_64-unknown-linux-musl.tar.gz"
      version "0.39.1"
      sha256 "ea783d258985fcc90337498cba1e766ae6ae44965d93e3c061fd1a1078cda167"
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
