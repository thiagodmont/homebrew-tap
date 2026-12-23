# Made by malote's release (scripts/formula.sh in thiagodmont/malote). Don't edit: the next release replaces it.
class Malote < Formula
  desc "Back up Gmail to your computer, encrypted, and search it offline"
  homepage "https://github.com/thiagodmont/malote"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/malote/releases/download/v0.1.0/malote-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "3ca1758ca2778619b15ff866ada6f374c0f5e5311b0db5eac13493343c6676d2"
    end
    on_intel do
      url "https://github.com/thiagodmont/malote/releases/download/v0.1.0/malote-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "a22f65fb05acbccb78c8e7236a09904c37459d139511f0d509db1277486fd6e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/malote/releases/download/v0.1.0/malote-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92931b8fa901b312e45e8df95faf2c15af92b26ea16b02e287519d366b1e2866"
    end
    on_intel do
      url "https://github.com/thiagodmont/malote/releases/download/v0.1.0/malote-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "edbe63201177c888ce19e356959fdccf3c12c346167b76b6a81eb6545c43b475"
    end
  end

  def install
    bin.install "malote"
    doc.install "THIRD-PARTY-LICENSES.txt"
  end

  def caveats
    <<~EOS
      Start with an app password from https://myaccount.google.com/apppasswords
        malote auth login
        malote sync
      Your mail is kept in ~/malote. Uninstalling malote does not remove it.
    EOS
  end

  test do
    assert_equal "malote #{version}", shell_output("#{bin}/malote --version").strip
    ENV["MALOTE_DIR"] = testpath/"mail"
    assert_match "malote auth login", shell_output("#{bin}/malote search invoice 2>&1", 4)
  end
end
