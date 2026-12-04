class Katafygio < Formula
  desc "Continuously archive Kubernetes manifests in Git"
  homepage "https://github.com/bpineau/katafygio"
  url "https://github.com/bpineau/katafygio/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "be6530d5416183e99f0c2538b046987d3ca6e5a8a8c82425a28ab3d6bf015973"
  license "MIT"

  bottle do
    root_url "https://github.com/bpineau/homebrew-tap/releases/download/katafygio-0.9.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "df6058340f96b8a8d7de6e58d6cbe175c54b77a25d8db736dfe2bfcf476b8f73"
    sha256 cellar: :any,                 x86_64_linux: "20a70ffe2df19dadd8bc7870b660906b1973fb27ee48a49bc94d43ba0d1d16eb"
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
