# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.1.0/towerline-0.1.0-darwin-arm64.tar.gz"
      sha256 "06a22654d4646c38d589b8dcb4e9eed7443487f8621e33e6a8d7b01aede5d5e6"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.1.0/towerline-0.1.0-darwin-x64.tar.gz"
      sha256 "97772364ed49a3eeb831ca9ad247c6b9d5468a90bacb7c6ec38e0df9c70d1449"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.1.0/towerline-0.1.0-linux-arm64.tar.gz"
      sha256 "999f2eefc11858ea5fab0dd37186847b3814b8c7a795d44efc870251a0582c68"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.1.0/towerline-0.1.0-linux-x64.tar.gz"
      sha256 "4d4e45e9b473b1b1e916ece7984bfe4ab5a75d95def40217e73627fdc143184a"
    end
  end

  def install
    bin.install "towerline"
  end

  def caveats
    <<~EOS
      The agent starts on demand. To keep it running as a launchd service (macOS):
        towerline agent install
      After an upgrade, run that again once nothing runs (`towerline ls`): the agent goes on with the
      version it started with until then, and restarting it ends the jobs it has.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/towerline --version").strip
    assert_match "no agent runs", shell_output("TOWERLINE_HOME=#{testpath}/tl #{bin}/towerline ls")
  end
end
