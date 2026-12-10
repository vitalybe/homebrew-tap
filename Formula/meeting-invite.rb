class MeetingInvite < Formula
  desc "Find free slots and send Outlook meeting invites from the terminal"
  homepage "https://github.com/vitalybe/meeting-invite"
  url "https://github.com/vitalybe/meeting-invite/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "5a3081c726821fc61cfe14eaf7af913970956e15def8b0f4020f04a72d919289"
  license :cannot_represent
  head "https://github.com/vitalybe/meeting-invite.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "meeting-invite", shell_output("#{bin}/meeting-invite --help")
  end
end
