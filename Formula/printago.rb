# typed: false
# frozen_string_literal: true

# Homebrew formula for the Printago CLI. Regenerate with:
#   (cd packages/tools/cli && npm version <patch|minor|major> && node scripts/release.mjs)
class Printago < Formula
  desc "Command-line client for the Printago 3D print management API"
  homepage "https://printago.io"
  url "https://registry.npmjs.org/@printago/cli/-/cli-0.1.0.tgz"
  sha256 "bcb9fe5c985db6d5af6304577b67fbb5e72b13586677f2dda7489a46071efd30"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    output = shell_output("#{bin}/printago --version")
    assert_match "0.1.0", output
  end
end
