# Homebrew tap for Katafygio

Install [Katafygio](https://github.com/bpineau/katafygio), a Kubernetes manifest archiver,
on macOS or Linux.

```sh
brew install bpineau/tap/katafygio
katafygio version
```

If Homebrew asks for explicit trust, run `brew trust --formula bpineau/tap/katafygio`.
To update an existing installation, run `brew update` and `brew upgrade katafygio`.
Homebrew installs a bottle when one is available for your platform and can also build from
the tagged source with `brew install --build-from-source bpineau/tap/katafygio`.

## Maintaining the tap

Publishing a stable Katafygio release opens a formula update. Homebrew Test Bot audits
the formula, builds bottles and tests the installation on macOS and Linux. A successful
release pull request publishes those bottles and updates the formula on `master`.

For other pull requests, run the **Publish bottles** workflow with the pull request number
and its reviewed head SHA. See the [Homebrew tap guide](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap).
