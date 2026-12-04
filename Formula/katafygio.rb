class Katafygio < Formula
  desc "Continuously archive Kubernetes manifests in Git"
  homepage "https://github.com/bpineau/katafygio"
  url "https://github.com/bpineau/katafygio/archive/refs/tags/v0.9.1.tar.gz"
  sha256 "7c3fa245a82e7d4640f65b41f6f3c6b672bf93cbcf93451134937b62edb82aed"
  license "MIT"

  bottle do
    root_url "https://github.com/bpineau/homebrew-tap/releases/download/katafygio-0.9.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "a997fce93f5326fed54221c36a50c799febc6a56516a47b0f5fcedf208fe1721"
    sha256 cellar: :any,                 x86_64_linux: "5e992e42d2ca29d1b5421ebd0276e37e531a9c17d2664aeb7373be70c8a7c2df"
  end

  depends_on "go" => :build

  uses_from_macos "git"

  def install
    ldflags = "-s -w -X github.com/bpineau/katafygio/cmd.version=#{version}"
    system "go", "build", *std_go_args(ldflags:)
    system "make", "man"
    man8.install "katafygio.8.gz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/katafygio version 2>&1")
    missing = testpath/"missing-kubeconfig"
    assert_match missing.to_s, shell_output("#{bin}/katafygio --dump-only --kube-config=#{missing} 2>&1", 1)
  end
end
