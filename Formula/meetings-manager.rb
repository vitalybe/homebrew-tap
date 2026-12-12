class MeetingsManager < Formula
  desc "Find free slots and send Outlook meeting invites from the terminal"
  homepage "https://github.com/vitalybe/meeting-invite"
  url "https://github.com/vitalybe/meeting-invite/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "e61c3776d9883dc16ef29d8cf3abddf314c7b248ef5e58c7c8a45c1efb766c22"
  license :cannot_represent
  head "https://github.com/vitalybe/meeting-invite.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "meetings-manager", shell_output("#{bin}/meetings-manager --help")
  end
end
