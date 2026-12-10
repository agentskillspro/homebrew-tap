class Asp < Formula
  desc "Install, verify and buy Agent Skills (SKILL.md) from the AgentSkillsPro marketplace"
  homepage "https://agentskillspro.com"
  url "https://github.com/agentskillspro/asp/archive/7e83fd9af1441d9164a2be6339deecb68494d332.tar.gz"
  version "0.1.0"
  sha256 "efb21b24342e13d3aa3e9b1dfa081317d435f455badd98b2f7278c95a0eb9e2f"
  license "MIT"

  # Pinned to main on 2026-12-10; switch to a release-tag tarball when asp cuts its first release.
  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked"
    bin.install "target/release/asp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asp --version")
  end
end
