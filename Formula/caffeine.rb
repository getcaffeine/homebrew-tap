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
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.6.0-universal-apple-darwin.tar.gz"
      sha256 "0ea1431a227ef28cdceccaaad76217f8c32f0add986c21c829690498cb11bf14"
    end
    on_intel do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.6.0-universal-apple-darwin.tar.gz"
      sha256 "0ea1431a227ef28cdceccaaad76217f8c32f0add986c21c829690498cb11bf14"
    end
  end

  on_linux do
    on_intel do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cd94f139849f179daa8863b693000b8c814cb4271077cbe24a66bfb220075522"
    end
    on_arm do
      url "https://pkg.getcaffeine.dev/bin/caffeine-1.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4657952cf158e988c29318406b7b46ad5a5511f679c599a920f6062749bc628b"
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
