# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.11.0/towerline-0.11.0-darwin-arm64.tar.gz"
      sha256 "11dfb39c91499ca868793612d9c2073395d4c33324542ca9e4606a9d8a0b167f"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.11.0/towerline-0.11.0-darwin-x64.tar.gz"
      sha256 "c99c2c39c6c5768243432f2b415e2e189aa81cd836d16fa21e8fee5d4878c1bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.11.0/towerline-0.11.0-linux-arm64.tar.gz"
      sha256 "93704eda20c3fde6048d159c3ba7b5bf4bea360f0e4c390902f9b74e28850bc9"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.11.0/towerline-0.11.0-linux-x64.tar.gz"
      sha256 "c865e82cea5163337ebd35bde01614881ffad89e1e3920172725453e9688a534"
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
