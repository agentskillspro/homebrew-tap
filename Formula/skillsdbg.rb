class Skillsdbg < Formula
  desc "Debugger and language server for SKILL.md: see what your Agent Skill sends to the model"
  homepage "https://github.com/agentskillspro/skillsdbg"
  url "https://github.com/agentskillspro/skillsdbg/archive/d6264d1cbbaf151d9a3b92cb9baf05e800206041.tar.gz"
  version "0.1.0"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  license "MIT"

  # Pinned to main on 2026-12-10; workspace builds only the `skillsdbg` CLI crate.
  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked", "-p", "skillsdbg"
    bin.install "target/release/skillsdbg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skillsdbg --version")
  end
end
