# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.8.0/towerline-0.8.0-darwin-arm64.tar.gz"
      sha256 "9100e0c89d3ba5395a02be369f4bb5b18af54235d00e72b9de9353fbe513d97c"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.8.0/towerline-0.8.0-darwin-x64.tar.gz"
      sha256 "3a37b2243a73abb40d7d7c899cb8ecbe53e66268e2b2e20f715504db7774df28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.8.0/towerline-0.8.0-linux-arm64.tar.gz"
      sha256 "c1231a22dba84886bfb0c64888b8f96e11ad79a42238cc1209606b0583b91be4"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.8.0/towerline-0.8.0-linux-x64.tar.gz"
      sha256 "8842e358568bf4bd0ca1b60874ff69bc0b33e7af659260a1b230496cef0844cd"
    end
  end

  def install
    bin.install "towerline"
    # The menu bar icon's helper (`towerline menu`), off the PATH.
    libexec.install "towerline-menubar" if OS.mac?
  end

  def caveats
    <<~EOS
      The agent starts on demand. To keep it running as a launchd service (macOS):
        towerline agent install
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
