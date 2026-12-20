# mildcn for Homebrew

Install the [mildcn CLI](https://github.com/mildcn/mildcn) on macOS or Linux.

```sh
brew tap mildcn/tap
brew trust --formula mildcn/tap/mildcn
brew install mildcn
mildcn --version
```

The trust command applies to this formula only. Skip it on older versions of Homebrew
that do not have the trust command. Run `brew upgrade mildcn` to update.

The first release creates and validates local configuration files.
