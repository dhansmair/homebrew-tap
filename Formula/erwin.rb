class Erwin < Formula
  desc "Tiling window manager for macOS with workspaces side by side"
  homepage "https://github.com/dhansmair/erwin"
  url "https://github.com/dhansmair/erwin/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "9502211aed7d2a5d8426530a2e836c2f0e0441b24eb4463de30a40ae59582dc1"
  license "MIT"
  head "https://github.com/dhansmair/erwin.git", branch: "main"

  depends_on macos: :sonoma

  def install
    # SwiftPM's own sandbox can't start inside Homebrew's.
    %w[erwin erwind].each do |product|
      system "swift", "build", "--disable-sandbox", "-c", "release", "--product", product
    end
    bin_path = Utils.safe_popen_read("swift", "build", "-c", "release", "--show-bin-path").chomp
    system "devtools/make-app", bin_path, "io.github.dhansmair.erwin", "Erwin", "-", "installed"

    # `erwin` finds Erwin.app next to its own binary, after resolving the symlink in bin.
    libexec.install "#{bin_path}/erwin", "#{bin_path}/erwind", "#{bin_path}/Erwin.app"
    bin.install_symlink libexec/"erwin"
  end

  def caveats
    <<~EOS
      Start erwin with:
        erwin start
      It copies Erwin.app into ~/Applications and asks for the Accessibility permission
      (System Settings > Privacy & Security > Accessibility).

      After `brew upgrade erwin`, run `erwin restart`. Each build is signed ad hoc, which
      macOS treats as a new app, so it asks for the permission again.

      Before `brew uninstall erwin`, run `erwin stop`, then remove ~/Applications/Erwin.app
      and its permission:
        tccutil reset Accessibility io.github.dhansmair.erwin
    EOS
  end

  test do
    assert_match(/^erwin \d/, shell_output("#{bin}/erwin --version"))
    assert_path_exists libexec/"Erwin.app/Contents/MacOS/erwind"
  end
end
