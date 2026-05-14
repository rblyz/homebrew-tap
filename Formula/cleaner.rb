class Cleaner < Formula
  desc "Terminal-based macOS app uninstaller — moves apps and leftovers to Trash"
  homepage "https://github.com/rblyz/mac-app-cleaner"
  url "https://github.com/rblyz/mac-app-cleaner/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "b239cb1544f22d4d9f5aca10dca60f429d16880b7079504e7a8c5a1f68f861b9"
  license "MIT"

  def install
    bin.install "cleaner.sh" => "cleaner"
  end

  test do
    assert_match "usage", shell_output("#{bin}/cleaner --help 2>&1", 1)
  end
end
