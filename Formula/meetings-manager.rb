class MeetingsManager < Formula
  desc "Find free slots and send Outlook meeting invites from the terminal"
  homepage "https://github.com/vitalybe/meeting-invite"
  url "https://github.com/vitalybe/meeting-invite/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "51c469e78cabfe77a9077bf4e422b5d9563b088daf8259c1bd5a809e7c8a17fa"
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
