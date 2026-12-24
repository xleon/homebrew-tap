class Lastre < Formula
  desc "Menu bar system monitor, developer disk cleaner and AI usage meter"
  homepage "https://github.com/xleon/Lastre"
  url "https://github.com/xleon/Lastre/archive/refs/tags/v0.4.0.tar.gz"
  # url, sha256 and the bottle block are updated by the Release workflow in xleon/Lastre on every v* tag.
  sha256 "c9b76cbb91cc5df4bef64d1f431ae4623685ed35777a8a6f469b20a05c99a417"
  license "MIT"
  head "https://github.com/xleon/Lastre.git", branch: "main"

  # Only to build from source: the bottle needs no Xcode. The Command Line Tools are not enough, they
  # lack the SwiftUI macro plugins and xcstringstool.
  depends_on xcode: ["26.0", :build]
  depends_on :macos

  on_macos do
    depends_on macos: :sequoia
  end

  def install
    app_version = build.head? ? "0.0.0" : version.to_s
    # Homebrew's clang shim breaks SwiftPM's C targets (swift-syntax), so build with the system PATH,
    # which reaches Xcode's toolchain through xcrun.
    with_env(PATH: "/usr/bin:/bin:/usr/sbin:/sbin") do
      system "scripts/bundle.sh", "--version", app_version, "--output", buildpath/"dist", "--disable-sandbox"
    end
    prefix.install "dist/Lastre.app"
    # Makes or removes ~/Applications/Lastre.app, the Spotlight and Launchpad launcher that opens the
    # opt path. The app makes it itself on first run; this is for doing it by hand.
    bin.install "scripts/lastre-launcher"
  end

  # Open at login through launchd with the stable opt path: a login item would point at the versioned
  # Cellar path, which `brew upgrade` removes.
  service do
    run [opt_prefix/"Lastre.app/Contents/MacOS/Lastre"]
    process_type :interactive
  end

  def caveats
    <<~EOS
      Lastre.app is in:
        #{opt_prefix}/Lastre.app

      The first time it opens, Lastre adds a launcher to ~/Applications so
      Spotlight and Launchpad find it; it keeps working after upgrades. Turn it
      off in Settings, or manage it by hand:
        lastre-launcher           # add it
        lastre-launcher --remove  # remove it

      If you made the Finder alias that earlier versions suggested, remove it:
      it stops working after an upgrade.
        rm /Applications/Lastre.app

      To open it at login (and now), use Homebrew's service, which keeps
      working after upgrades:
        brew services start lastre

      After an upgrade, restart it to run the new version:
        brew services restart lastre

      To open it once:
        open #{opt_prefix}/Lastre.app

      macOS may ask again for Location access (the Wi-Fi network name) after
      each upgrade, because every build gets a new ad hoc signature.
    EOS
  end

  test do
    assert_predicate prefix/"Lastre.app/Contents/MacOS/Lastre", :executable?
    assert_predicate bin/"lastre-launcher", :executable?
  end
end
