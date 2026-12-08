class MeetingInvite < Formula
  desc "Find free slots and send Outlook meeting invites from the terminal"
  homepage "https://github.com/vitalybe/meeting-invite"
  url "https://github.com/vitalybe/meeting-invite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f17049f314008b7c7d714b5275ad10ba242c8d78044e9c0fd0131ed6fe5ce034"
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
