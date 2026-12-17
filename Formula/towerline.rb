# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.12.0/towerline-0.12.0-darwin-arm64.tar.gz"
      sha256 "0364dc354f24beea442e1109ced4bd4b5538e537452a101a8fa7f93413c47310"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.12.0/towerline-0.12.0-darwin-x64.tar.gz"
      sha256 "7c8793666deb93a4be047653ac9d5ca31d5767714a0b35a3a5a7c568f289cec7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.12.0/towerline-0.12.0-linux-arm64.tar.gz"
      sha256 "6ea54b2763ecba75271bb6172c201ef6dfe6222e138716b7416d5c5aeee55058"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.12.0/towerline-0.12.0-linux-x64.tar.gz"
      sha256 "eda17c2557d95279a0aff5c64bea42d57be6fbb81d6781b50bea3d97dc5a7f1d"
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
