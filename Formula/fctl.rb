class Fctl < Formula
  desc "Software factory for Claude Code: agents in sandboxes on your own machine"
  homepage "https://fctl.sh"
  url "https://fctl.sh/releases/v0.40.3/fctl-aarch64-apple-darwin.tar.gz"
  sha256 "aed11126c46f003366dbb4230af71ae08236ebc77c8d1fd12e75100f7dd67278"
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
      url "https://fctl.sh/releases/v0.40.3/fctl-x86_64-apple-darwin.tar.gz"
      version "0.40.3"
      sha256 "ff0d7158c6d9e8099171505bae6413647f19a3e0688431279e2db85cadbf97d5"
    end
  end

  on_linux do
    on_arm do
      url "https://fctl.sh/releases/v0.40.3/fctl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "080b1a3ba7f4333d2e2bce02070aa72717a2a2eff5d42e4edd785d4a5336ee66"
    end
    on_intel do
      url "https://fctl.sh/releases/v0.40.3/fctl-x86_64-unknown-linux-musl.tar.gz"
      version "0.40.3"
      sha256 "1f9dd2852a789cb4281625a03eb8a07510f7a350842c69b98b0a3a2ce5c7d870"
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
