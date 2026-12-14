# Copyright 2026 Zarqnix Private Limited
# SPDX-License-Identifier: Apache-2.0
class Gasket < Formula
  desc "Local sandbox and flight recorder for AI coding agents"
  homepage "https://zarqnix.com/gasket"
  # The same archive and SHA-256 as the GitHub release and the install script.
  url "https://github.com/Zarqnix/gasket/releases/download/v0.1.2/gasket-macos-universal.tar.gz"
  sha256 "a7a0615f7a35f0e6f4d0006b1fe153ccd581c407b9e9f376e2d1f5c55b9f102a"
  license "Apache-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  # Tested on Apple silicon only. The binary also contains Intel code, but it
  # hasn't been run on an Intel Mac yet.
  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "gasket"
  end

  # `brew test` runs inside Homebrew's own sandbox, where Gasket can't start
  # another one, so a real run is tested in this tap's CI instead.
  test do
    assert_match "gasket #{version}", shell_output("#{bin}/gasket --version")
  end
end
