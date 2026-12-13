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
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.4.0-universal-apple-darwin.tar.gz"
      sha256 "082f1865018bd24b0702d82e3e60b0934aba4e94fc86e9ed27209055ebc35a22"
    end
    on_intel do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.4.0-universal-apple-darwin.tar.gz"
      sha256 "082f1865018bd24b0702d82e3e60b0934aba4e94fc86e9ed27209055ebc35a22"
    end
  end

  on_linux do
    on_intel do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "180b43a55bdfa362f645475dbe06bf85084d43e4ee3e87f657e85c29eef9e6d6"
    end
    on_arm do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c0905e2804b8b5f31d04a1bdefef314d044150a1118561ff202d0144328631d"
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
