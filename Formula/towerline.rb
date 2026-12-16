# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.7.0/towerline-0.7.0-darwin-arm64.tar.gz"
      sha256 "a07c8c8471f4d907f0d71ec81e38e4cfb899f3d54e93d92f226f04b624e5ee2b"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.7.0/towerline-0.7.0-darwin-x64.tar.gz"
      sha256 "0d94093d66a3bc6cd0f205ab715d04a6b01d71152cff8339000485abdaab12f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.7.0/towerline-0.7.0-linux-arm64.tar.gz"
      sha256 "8eb4c8b83fc140b46dd83a67876162160ee8d43f23b873f708b0f6cc72a3e6a4"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.7.0/towerline-0.7.0-linux-x64.tar.gz"
      sha256 "bdadb31fc485a099297814a98755904e6e03eb7905869a1d520a1c23be6702e4"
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
