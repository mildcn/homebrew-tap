class Mildcn < Formula
  desc "Create and validate mildcn project configurations for PostgreSQL and Turso"
  homepage "https://github.com/mildcn/mildcn"
  url "https://github.com/mildcn/mildcn/releases/download/v0.0.1/mildcn-0.0.1.tgz"
  sha256 "5c24ce123cf99441b195972d777dee4423f3dc77bf2c9b3485044ed2205297f8"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin", "package.json", "packages"
    bin.install_symlink libexec/"bin/mildcn.js" => "mildcn"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mildcn --version").strip
    system bin/"mildcn", "init", "--engine", "turso"
    assert_match "turso", shell_output("#{bin}/mildcn check")
    assert_match "Already exists", shell_output("#{bin}/mildcn init 2>&1", 1)
  end
end
