class Skillterm < Formula
  desc "Make your coding agent fluent in any CLI: generate Agent Skills from --help and man pages"
  homepage "https://skillterm.agentskillspro.com"
  url "https://github.com/agentskillspro/skillterm/archive/938904fba32e04f41758c99a890abb5d56594f16.tar.gz"
  version "0.1.0"
  sha256 "9c7ca778bdbbdedc0cd86f85ff1d674311b1fe916a23fced6f68d75fd54010cb"
  license "MIT"

  # Pinned to main on 2026-12-10; workspace builds only the `skillterm` binary crate.
  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked", "-p", "skillterm"
    bin.install "target/release/skillterm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skillterm --version")
  end
end
