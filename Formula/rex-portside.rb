class RexPortside < Formula
  desc "Live panel of a Rex tab's web servers and crit reviews"
  homepage "https://github.com/stv-io/rex-portside"
  url "https://github.com/stv-io/rex-portside/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f700ede4b251e122f8b49516fc1d6a6a5831b2d2cb9e2ad8f6a97aeeff0be0aa"
  license "MIT"

  depends_on "go" => :build

  # The program and the plugin sit together, as in the repo: the plugin runs ../../bin/portside.
  def install
    system "go", "build", *std_go_args(ldflags: "-s -w", output: libexec/"bin/portside"), "./cmd/portside"
    libexec.install "lua"
    bin.install_symlink libexec/"bin/portside"
  end

  def caveats
    <<~EOS
      Add the plugin to ~/.config/rex/init.lua, then run `rex config reload`:
        package.path = "#{opt_libexec}/lua/?/init.lua;" .. package.path
        require("rex-portside").setup({})

      Before you uninstall, run `portside auto off` if you turned it on.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/portside --version")
  end
end
