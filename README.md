# Michaelishri Homebrew Tap

Homebrew formulae maintained by Michael Ishri.

## Install Cast

Install the Cast command-line interface:

```sh
brew install michaelishri/tap/cast
```

Install the Cast menu-bar application on macOS:

```sh
brew install --cask michaelishri/tap/cast-desktop
```

Alternatively, tap the repository first:

```sh
brew tap michaelishri/tap
brew install cast
brew install --cask cast-desktop
```

In a `Brewfile`:

```ruby
tap "michaelishri/tap"
brew "cast"
cask "cast-desktop"
```

Cast documentation and source code live at
[michaelishri/cast-rs](https://github.com/michaelishri/cast-rs).

## Install Scheduler

Scheduler is a macOS app that runs your scripts on a schedule and shows their
output. It needs a Mac with Apple silicon:

```sh
brew trust --cask michaelishri/tap/scheduler
brew install --cask michaelishri/tap/scheduler
```

The first line tells Homebrew that you trust this cask, which it asks for
before it installs anything from outside its own collection.

In a `Brewfile`:

```ruby
tap "michaelishri/tap"
cask "scheduler"
```

See the [Scheduler repository](https://github.com/michaelishri/scheduler) for
what it does and how to connect an agent to it over MCP.

## Install exmd

```sh
brew install michaelishri/tap/exmd
```

The formula supports macOS and Linux on ARM64 and x86-64. Run `exmd --help`
to get started. See the [exmd repository](https://github.com/michaelishri/exmd)
for usage and examples.
