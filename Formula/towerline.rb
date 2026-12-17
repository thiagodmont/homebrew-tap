# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.13.0/towerline-0.13.0-darwin-arm64.tar.gz"
      sha256 "9bf2ea23357e3108f1fce2b4a2806b41d91d46ef4f5cd8f06bd84be605deb830"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.13.0/towerline-0.13.0-darwin-x64.tar.gz"
      sha256 "bcad4f8410403c3e11a1e7a766ade48db624207961ad622f4c8a4a6740c7da75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.13.0/towerline-0.13.0-linux-arm64.tar.gz"
      sha256 "8ded0a33ad6ee32806f27ed25fce79306ced1f5265db7baa8c6df549b38be791"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.13.0/towerline-0.13.0-linux-x64.tar.gz"
      sha256 "7c242b39bdc07c8de1a9e5be0bfae7b70f19816c892dfbbd587f0b91288087b8"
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
