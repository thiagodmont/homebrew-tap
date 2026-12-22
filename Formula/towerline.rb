# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.23.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.23.1/towerline-0.23.1-darwin-arm64.tar.gz"
      sha256 "571e19adc3d48b9c274b846a12fe8051cc506af5412145243bf80e87d61c918f"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.23.1/towerline-0.23.1-darwin-x64.tar.gz"
      sha256 "e6b67528f44acb508786c535219c304cee43689dc3086a4a9b0a4b84a4c0f99e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.23.1/towerline-0.23.1-linux-arm64.tar.gz"
      sha256 "e4891e8c24d3c2f1d6baab80e587f7f432a0d9f904917f43343648443d4a6062"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.23.1/towerline-0.23.1-linux-x64.tar.gz"
      sha256 "15b9e51296e5c7403d06b796ac88b8aa11a8ba90cfd5ebb83be35ba919a82080"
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
