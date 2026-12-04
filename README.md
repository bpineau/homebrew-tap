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

The tap checks for a published stable Katafygio release every six hours. To check immediately,
run `gh workflow run sync.yml --repo bpineau/homebrew-tap`. The same check verifies that the
current formula's macOS ARM64 and Linux x86-64 bottles are publicly accessible and that their
SHA-256 digests match the GitHub release assets. A new version opens a formula pull request
using the tap's own Actions token.

For a bot-created pull request, select **Approve workflows to run** when GitHub prompts.
Homebrew Test Bot audits the formula, builds bottles and tests the installation on macOS and
Linux. Leave the version update PR open until the publisher checks the tested commit SHA,
uploads the bottles and applies the formula update to `master`.

For other pull requests, run the **Publish bottles** workflow with the pull request number
and its reviewed head SHA. See the [Homebrew tap guide](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap).
