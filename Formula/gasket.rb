# Copyright 2026 Zarqnix Private Limited
# SPDX-License-Identifier: Apache-2.0
class Gasket < Formula
  desc "Local sandbox and flight recorder for AI coding agents"
  homepage "https://zarqnix.com/gasket"
  # The same archive and SHA-256 as the GitHub release and the install script.
  url "https://github.com/Zarqnix/gasket/releases/download/v0.1.1/gasket-macos-universal.tar.gz"
  sha256 "b93db38c2f88318266a6ca5970888af11d31887972da28f19881edf9ba1c6c05"
  version "0.1.1"
  license "Apache-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  # Tested on Apple silicon only. The binary also contains Intel code, but it
  # hasn't been run on an Intel Mac yet.
  depends_on arch: :arm64
  depends_on macos: :ventura
  depends_on :macos

  def install
    bin.install "gasket"
  end

  # `brew test` runs inside Homebrew's own sandbox, where Gasket can't start
  # another one, so a real run is tested in this tap's CI instead.
  test do
    assert_match "gasket #{version}", shell_output("#{bin}/gasket --version")
  end
end
