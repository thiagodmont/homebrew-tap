# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.20.0/towerline-0.20.0-darwin-arm64.tar.gz"
      sha256 "936cde040ba4edb93a308d856de88a649dbc32d38f5a1c1d3080975599f9afc1"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.20.0/towerline-0.20.0-darwin-x64.tar.gz"
      sha256 "3bf719a06d38664512a4aa5723bba9a45c5cd4d726d2a44aaae05b4cdae27237"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.20.0/towerline-0.20.0-linux-arm64.tar.gz"
      sha256 "655e093cda28c91ccf7257f103a3aad5e88db381f1b6caf4ecf1c6075ee168ac"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.20.0/towerline-0.20.0-linux-x64.tar.gz"
      sha256 "8d34fb4b33ce96b33dffc6208eca45b7ac0c5eb8ee44bd648f5a114ada687e46"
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
