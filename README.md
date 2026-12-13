# homebrew-tap

Homebrew formula for [caffeine](https://getcaffeine.dev), an agent factory for the terminal.

```bash
brew install getcaffeine/tap/caffeine
```

The full name matters: `brew install caffeine` alone installs an unrelated cask (a macOS app that keeps the screen awake).

It installs `caffeine`, `caffeine-event` and the zsh, bash and fish completions, from the binaries at [pkg.getcaffeine.dev](https://pkg.getcaffeine.dev): a universal binary on macOS, a static musl binary on Linux (x86_64 and aarch64). `brew upgrade` takes each new release.

`Formula/caffeine.rb` is rewritten by caffeine's release workflow: do not edit it by hand. Docs: [doc.getcaffeine.dev](https://doc.getcaffeine.dev/docs/getting-started).
