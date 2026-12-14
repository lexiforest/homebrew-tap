Formulae for the impersonate suite.

For `curl-impersonate`, prefer the [official Homebrew formula](https://formulae.brew.sh/formula/curl-impersonate):

```sh
brew install homebrew/core/curl-impersonate
```

This tap tracks the latest upstream releases and can provide newer versions before
they reach Homebrew core. Use it when you need the latest `curl-impersonate` release,
or to install `curl-cffi`.

Install on macOS or Linux (ARM64 or x86-64):

```sh
brew install lexiforest/tap/curl-impersonate
brew install lexiforest/tap/curl-cffi
```

Linux packages use the GNU/glibc builds and manylinux wheels.

Update `curl-impersonate` downloads and checksums for both operating systems:

```sh
./script/update-curl-impersonate --dry-run
./script/update-curl-impersonate
```
