# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.2.0/towerline-0.2.0-darwin-arm64.tar.gz"
      sha256 "ec731a2e6ace2c2393388bdc1cb06c0d593f390fcbf9192eaa58dd0564ace088"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.2.0/towerline-0.2.0-darwin-x64.tar.gz"
      sha256 "ff7dc6e443eeb555cab688fb4ad3d215bc2ed5927d237510810a21cb06a6e11b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.2.0/towerline-0.2.0-linux-arm64.tar.gz"
      sha256 "9cf64306ecd8398d14ea10f1fc705ec9cbadd91f0d4a1ab48be601e10df43e9e"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.2.0/towerline-0.2.0-linux-x64.tar.gz"
      sha256 "fb337b66035379bdfef9f95efa2facbe2ffb2f2906a8c582e5ab39029840a59c"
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
