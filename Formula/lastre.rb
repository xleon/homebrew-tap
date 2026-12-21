class Lastre < Formula
  desc "Menu bar system monitor, developer disk cleaner and AI usage meter"
  homepage "https://github.com/xleon/Lastre"
  url "https://github.com/xleon/Lastre/archive/refs/tags/v0.2.4.tar.gz"
  # url and sha256 are updated by the Release workflow in xleon/Lastre on every v* tag.
  sha256 "a49f7e97cf391172f9c849bd3efd614794aa2d8e6ff510df75eb353da42d0790"
  license "MIT"
  head "https://github.com/xleon/Lastre.git", branch: "main"

  # The Command Line Tools are not enough: they lack the SwiftUI macro plugins and xcstringstool.
  depends_on xcode: ["26.0", :build]
  depends_on :macos

  on_macos do
    depends_on macos: :sonoma
  end

  def install
    app_version = build.head? ? "0.0.0" : version.to_s
    # Homebrew's clang shim breaks SwiftPM's C targets (swift-syntax), so build with the system PATH,
    # which reaches Xcode's toolchain through xcrun.
    with_env(PATH: "/usr/bin:/bin:/usr/sbin:/sbin") do
      system "scripts/bundle.sh", "--version", app_version, "--output", buildpath/"dist", "--disable-sandbox"
    end
    prefix.install "dist/Lastre.app"
    # Makes ~/Applications/Lastre.app, a launcher for Spotlight and Launchpad that opens the opt path.
    bin.install "scripts/lastre-launcher"
  end

  # Open at login through launchd with the stable opt path: the app's own login item would point at
  # the versioned Cellar path, which `brew upgrade` removes.
  service do
    run [opt_prefix/"Lastre.app/Contents/MacOS/Lastre"]
    process_type :interactive
  end

  def caveats
    <<~EOS
      Lastre.app is in:
        #{opt_prefix}/Lastre.app

      To find it in Spotlight and Launchpad, add a launcher to ~/Applications
      (once; it keeps working after upgrades):
        lastre-launcher

      If you made the Finder alias that earlier versions suggested, remove it:
      it stops working after an upgrade.
        rm /Applications/Lastre.app

      To open it at login (and now), use Homebrew's service instead of the
      app's own setting, so it keeps working after upgrades:
        brew services start lastre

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
