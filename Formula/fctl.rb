class Fctl < Formula
  desc "Software factory for Claude Code: agents in sandboxes on your own machine"
  homepage "https://fctl.sh"
  url "https://fctl.sh/releases/v0.40.0/fctl-aarch64-apple-darwin.tar.gz"
  sha256 "fa280ae4b247fecfc60f5ad3a49af3550f0cf06b3bda6aa78463499e8aa08536"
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
      url "https://fctl.sh/releases/v0.40.0/fctl-x86_64-apple-darwin.tar.gz"
      version "0.40.0"
      sha256 "4ed398e29902a5f813193f3ddb4cbf396f8e3c01982075891827d73e617e4923"
    end
  end

  on_linux do
    on_arm do
      url "https://fctl.sh/releases/v0.40.0/fctl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0436fb1effb362d2126e62ace16f9ae175ff50482016f52daee77f2379388839"
    end
    on_intel do
      url "https://fctl.sh/releases/v0.40.0/fctl-x86_64-unknown-linux-musl.tar.gz"
      version "0.40.0"
      sha256 "f0ca35eda91b9390862a08c44a023a64588d5275b4176f19b647ebe2a9488241"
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
