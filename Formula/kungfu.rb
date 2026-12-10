class Kungfu < Formula
  desc "Scan, sandbox and serve Agent Skills (SKILL.md) on your own servers"
  homepage "https://kungfu.agentskillspro.com"
  url "https://github.com/agentskillspro/kungfu/archive/85c67e6a1b63cceb56404ecf9353a53199f45e74.tar.gz"
  version "0.1.0"
  sha256 "4064d3d6d6ee03fe5e2925cd21169817a0618eee03542b7b40a840e9161ada61"
  license "MIT"

  # Pinned to main on 2026-12-10. Default features only: the optional web-UI
  # embed needs web-ui/dist, which is not committed to the repository.
  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked"
    bin.install "target/release/kungfu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kungfu --version")
  end
end
