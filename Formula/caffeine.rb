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
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.8.0-universal-apple-darwin.tar.gz"
      sha256 "ebfcd371917dc3c6bd48d776fd739ab15bbebd1acecc961dbc975bb810c5faee"
    end
    on_intel do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.8.0-universal-apple-darwin.tar.gz"
      sha256 "ebfcd371917dc3c6bd48d776fd739ab15bbebd1acecc961dbc975bb810c5faee"
    end
  end

  on_linux do
    on_intel do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a2f6673a99bbc869866770750f04a43ef122ee04bb0ed6f308b7739cd976563"
    end
    on_arm do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "938a3c56a1c466bbbca190f0d400d013c66e8f28fabb3292a250382debc80650"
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
