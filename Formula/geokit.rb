class Geokit < Formula
  desc "Official CLI for Generative Engine Optimization (GEO) & AI SEO Audits"
  homepage "https://geokit.site"
  url "https://registry.npmjs.org/geokit-cli/-/geokit-cli-0.1.0.tgz"
  sha256 "b409b36a474b6286dbe8daa0132a57d68eec28101c3b856cdc9a86f00c6fa55a"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    system "#{bin}/geokit", "help"
  end
end
