class Katafygio < Formula
  desc "Continuously archive Kubernetes manifests in Git"
  homepage "https://github.com/bpineau/katafygio"
  url "https://github.com/bpineau/katafygio/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "be6530d5416183e99f0c2538b046987d3ca6e5a8a8c82425a28ab3d6bf015973"
  license "MIT"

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
