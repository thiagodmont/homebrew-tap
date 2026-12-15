# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.4.0/towerline-0.4.0-darwin-arm64.tar.gz"
      sha256 "b92257dcd9e45aa4a7c87043847546eca7378c49fc54e16f91873b8c16ec4318"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.4.0/towerline-0.4.0-darwin-x64.tar.gz"
      sha256 "3ad5e64cb29f8ece6fff50898f8c3e9707b9905a74554defedf24b96c28f7f71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.4.0/towerline-0.4.0-linux-arm64.tar.gz"
      sha256 "9722fb7bedec884cbf40fd405181743ff8585cc493a2afd60d69b1f1e3b65983"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.4.0/towerline-0.4.0-linux-x64.tar.gz"
      sha256 "be3ca586f1d87c924f175534aa4f629d31bddf0e6dfb4047ff4976e1abb4af22"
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
