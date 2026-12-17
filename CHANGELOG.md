# Changelog

All notable changes to this project will be documented in this file.

The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project
adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

### Changed

### Removed

### Fixed

- Keep the `XDG_RUNTIME_DIR` that systemd or PAM sets. Fall back to
  `/run/user/$UID` only if the variable is not set. A fixed `~/.local/run`
  broke `systemctl --user` and other session services.
- Fall back to `/run/user/$UID` only if it exists. On macOS, use `$TMPDIR`
  instead. Without both, use `~/.local/run`. `/run` does not exist on macOS,
  so tools like `fnm` failed to create files in `XDG_RUNTIME_DIR`.

## [0.2.0]

### Fixed

- Portability between `bash` and `zsh` for the `setup_xdg.sh`.

## [0.1.0]

### Added

- Initial release of the XDG Directories plugin for `oh-my-zsh`.
- Support for `xdg-basedirs.bash` for bash users.
