# typed: false
# frozen_string_literal: true

# Homebrew formula for the Printago CLI. Regenerate with:
#   (cd packages/tools/cli && npm version <patch|minor|major> && node scripts/release.mjs)
class Printago < Formula
  desc "Command-line client for the Printago 3D print management API"
  homepage "https://printago.io"
  url "https://registry.npmjs.org/@printago/cli/-/cli-0.2.0.tgz"
  sha256 "be755689df3423c105f802a75acc13725eb96d6c019e2fdc2559cb1f5357f3d5"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    output = shell_output("#{bin}/printago --version")
    assert_match "0.2.0", output
  end
end
