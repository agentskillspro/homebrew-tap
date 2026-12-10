class Serum < Formula
  desc "Rank LLMs on domain behavior batteries and gate CI on alignment regressions (AQ)"
  homepage "https://serum.agentskillspro.com"
  url "https://github.com/agentskillspro/serum/archive/f87dd64c70dfdc6a30a910f1c395d438f0997c10.tar.gz"
  version "0.1.0"
  sha256 "972d4cc3886b047ae36f22b9c99be281c8c9e91f2ee66bc3c15beca6c4aa1c59"
  license "MIT"

  # Pinned to main on 2026-12-10; workspace builds only the `serum-cli` crate.
  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked", "-p", "serum-cli"
    bin.install "target/release/serum"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/serum --version")
  end
end
