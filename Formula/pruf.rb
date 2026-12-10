class Pruf < Formula
  desc "Find out why your Claude skill doesn't fire, and fix it: lint and trace SKILL.md"
  homepage "https://github.com/agentskillspro/pruf"
  url "https://github.com/agentskillspro/pruf/archive/7b06d265d132a26f007f64f33bcc8bca2a73fb6d.tar.gz"
  version "0.1.0"
  sha256 "f272be7de5c01156d25e71e8ac78c5e60495cf0bfa0da246ea7bc30617a5141f"
  license "MIT"

  # Pinned to main on 2026-12-10; workspace builds only the `pruf` CLI crate.
  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked", "-p", "pruf"
    bin.install "target/release/pruf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pruf --version")
  end
end
