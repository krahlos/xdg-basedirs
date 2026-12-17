# Changelog

All notable changes to this project will be documented in this file.

The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project
adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.4] - 2026-12-17

### Fixed

- Keep the `XDG_RUNTIME_DIR` that systemd or PAM sets. Fall back to
  `/run/user/$UID` only if the variable is not set. A fixed `~/.local/run`
  broke `systemctl --user` and other session services.
- Fall back to `/run/user/$UID` only if it exists. On macOS, use `$TMPDIR`
  instead. Without both, use `~/.local/run`. `/run` does not exist on macOS,
  so tools like `fnm` failed to create files in `XDG_RUNTIME_DIR`.

## [0.1.3] - 2026-03-06

### Fixed

- Avoid `eval`, so that `xtrace` output no longer leaks into the terminal.

## [0.1.2] - 2026-03-06

### Fixed

- Quote the path in the `source` call.
- Remove `pipefail` from the sourced file. It changed the options of the
  user's shell.
- Indirect variable expansion works in both `bash` and `zsh`.
- Report errors when a directory cannot be created.

## [0.1.1] - 2026-01-10

### Added

- License, code of conduct, `CODEOWNERS` and a pre-commit configuration.

### Fixed

- Portability between `bash` and `zsh` for the `setup_xdg.sh`.
- Quote the path in the `source` calls and keep helper variables `local`.

## [0.1.0] - 2025-04-10

### Added

- Initial release of the XDG Directories plugin for `oh-my-zsh`.
- Support for `xdg-basedirs.bash` for bash users.

[Unreleased]: https://github.com/krahlos/xdg-basedirs/compare/v0.1.4...HEAD
[0.1.4]: https://github.com/krahlos/xdg-basedirs/compare/v0.1.3...v0.1.4
[0.1.3]: https://github.com/krahlos/xdg-basedirs/compare/0.1.2...v0.1.3
[0.1.2]: https://github.com/krahlos/xdg-basedirs/compare/0.1.1...0.1.2
[0.1.1]: https://github.com/krahlos/xdg-basedirs/compare/0.1.0...0.1.1
[0.1.0]: https://github.com/krahlos/xdg-basedirs/releases/tag/0.1.0
