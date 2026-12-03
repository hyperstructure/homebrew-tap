class Fctl < Formula
  desc "Software factory for Claude Code: agents in sandboxes on your own machine"
  homepage "https://fctl.sh"
  url "https://fctl.sh/releases/v0.40.2/fctl-aarch64-apple-darwin.tar.gz"
  sha256 "814e9cdada68b77cff7769487a4dc8a9f95e368ddff98d4308c9ccc8471e1e71"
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
      url "https://fctl.sh/releases/v0.40.2/fctl-x86_64-apple-darwin.tar.gz"
      version "0.40.2"
      sha256 "65e575b110ef5ecc8bab3a62177cc5d591b75af8608f94dcae82ffe87e2bf80c"
    end
  end

  on_linux do
    on_arm do
      url "https://fctl.sh/releases/v0.40.2/fctl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5a8c1ba067dd0fe3c4a88dc15bc5a98082cd3aa9547e3dd06be6c218a8ed9083"
    end
    on_intel do
      url "https://fctl.sh/releases/v0.40.2/fctl-x86_64-unknown-linux-musl.tar.gz"
      version "0.40.2"
      sha256 "6d495b5609a6f25fb03696e581a1317fbb86a06be2ae4d5ea8e115e744b88af8"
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
