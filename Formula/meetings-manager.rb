class MeetingsManager < Formula
  desc "Find free slots and send Outlook meeting invites from the terminal"
  homepage "https://github.com/vitalybe/meeting-invite"
  url "https://github.com/vitalybe/meeting-invite/archive/refs/tags/v0.10.3.tar.gz"
  sha256 "f7fddef27314fa9ce24bf5e7a91b0122010b3e751b13ae61b4b5da4ec59222cd"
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
