# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.3.0/towerline-0.3.0-darwin-arm64.tar.gz"
      sha256 "cb71fe2f33205b4cba1a6424509ebf648162a89bbf13bf9433282699d3a53b49"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.3.0/towerline-0.3.0-darwin-x64.tar.gz"
      sha256 "236284d80cd564e5f7f020f214a967f8cd585a6e56be66f2fa3f27843b0256e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.3.0/towerline-0.3.0-linux-arm64.tar.gz"
      sha256 "b25c7bce05233947b2822e9b3caf1a5148be21fea01fdea092b0a4e26c772518"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.3.0/towerline-0.3.0-linux-x64.tar.gz"
      sha256 "d0c43ffd4895e77de8d81e155967d0925e2f96da033046d271c6e6dc69e684b9"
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
