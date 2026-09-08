class A11ykit < Formula
  desc "15 free client-side web accessibility & WCAG 2.2 tools with zero code uploads"
  homepage "https://a11ykit.site"
  url "https://registry.npmjs.org/a11ykit-cli/-/a11ykit-cli-1.0.0.tgz"
  sha256 "6ac6b649a59bb94436925f4f4866f34ae058ed7c502f966ce608401be7d8b0f1"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    system "#{bin}/a11ykit", "--help"
  end
end
