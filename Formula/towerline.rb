# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.34.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.34.0/towerline-0.34.0-darwin-arm64.tar.gz"
      sha256 "7a1aa9003cb023298aa0eea2607a945d3413f760245e0c2342be664d7079f1cf"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.34.0/towerline-0.34.0-darwin-x64.tar.gz"
      sha256 "9e1208d3b5907027eb2ee259f6b8c22be77a18d45f82fe6817b0d90d0c64275b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.34.0/towerline-0.34.0-linux-arm64.tar.gz"
      sha256 "0858a543748ca10740401b7aaa88ba28b71c48625b488a57ad054171c35d2012"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.34.0/towerline-0.34.0-linux-x64.tar.gz"
      sha256 "2769e37b596b642cdbe70599fe258dc66daac88e2003f9382a77abe1d82b9758"
    end
  end

  def install
    bin.install "towerline"
    # The menu bar icon's helper (`towerline menu`) and the service's launcher (`towerline agent install`), off the PATH.
    libexec.install "towerline-menubar", "towerline-launcher" if OS.mac?
  end

  def caveats
    <<~EOS
      The agent starts on demand. To keep it running as a launchd service (macOS):
        towerline agent install
      Installed before 0.29.0? Run that again, once: macOS then stops asking about Documents at each upgrade.
      After an upgrade the agent restarts into the new version once nothing runs or waits.
      One from 0.1.0 doesn't: once `towerline ls` shows nothing, run `towerline agent install`
      again if you installed it with 0.1.0, else `towerline agent restart`.
      To see what runs and waits in the menu bar (macOS): towerline menu
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/towerline --version").strip
    assert_match "no agent runs", shell_output("TOWERLINE_HOME=#{testpath}/tl #{bin}/towerline ls")
  end
end
