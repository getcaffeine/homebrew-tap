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
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.7.0-universal-apple-darwin.tar.gz"
      sha256 "0707d92f771d67e66f317625d3820204932c1225bfedd7f1d54f6b925745d56b"
    end
    on_intel do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.7.0-universal-apple-darwin.tar.gz"
      sha256 "0707d92f771d67e66f317625d3820204932c1225bfedd7f1d54f6b925745d56b"
    end
  end

  on_linux do
    on_intel do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a6c3659c66a5f1bb558fc0b8ddd4df456c7aa7ccddf72b2d023fec2a35b0ba7d"
    end
    on_arm do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "198577d1a6f25232f26fe9003b45bca7ac7474c47f0b9681f7c1954f2e74b115"
    end
  end

  def install
    bin.install "caffeine"
    bin.install "caffeine-event" if File.exist?("caffeine-event")
    generate_completions_from_executable(bin/"caffeine", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/caffeine --version")
  end
end
