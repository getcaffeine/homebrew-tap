# Written by caffeine's release workflow: edits here are overwritten.
class Caffeine < Formula
  desc "Agent factory: pipelines of shell scripts and AI agents"
  homepage "https://getcaffeine.dev"
  license :cannot_represent

  livecheck do
    url "https://pkg.getcaffeine.dev/bin/versions.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  # One universal binary for Apple silicon and Intel.
  on_macos do
    on_arm do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.9.0-universal-apple-darwin.tar.gz"
      sha256 "7a3347938f8be275c082301d90dd7228e0fe51f0b78c5adfb902d07c393d4170"
    end
    on_intel do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.9.0-universal-apple-darwin.tar.gz"
      sha256 "7a3347938f8be275c082301d90dd7228e0fe51f0b78c5adfb902d07c393d4170"
    end
  end

  on_linux do
    on_intel do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "40530ab8f6c9d1eafe2b73939cdf9438036f44e23eee53e533914b481cf59f85"
    end
    on_arm do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "da31b3b07dcc093182aeed3b61f47a3e4a574c01c912a636a877b5e95e1ebd4f"
    end
  end

  def install
    bin.install "caffeine"
    bin.install "caffeine-event" if File.exist?("caffeine-event")
    bin.install "caffeine-runner" if File.exist?("caffeine-runner")
    generate_completions_from_executable(bin/"caffeine", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/caffeine --version")
  end
end
