# typed: strict
# frozen_string_literal: true

cask "gemini-bar-limit" do
  version "0.1.1"
  sha256 "e5e27651ede37a264b6730aa2d6ce66e7b7be15a1bcba7ef771759f9169af859"

  url "https://github.com/filiptepper/gemini-bar-limit/releases/download/v#{version}/GeminiBarLimit-#{version}-macOS.zip"
  name "GeminiBarLimit"
  desc "Menu-bar display of Gemini and Antigravity usage limits (unofficial)"
  homepage "https://github.com/filiptepper/gemini-bar-limit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "GeminiBarLimit.app"

  zap trash: "~/Library/Preferences/dev.local.geminibarlimit.plist"

  caveats <<~EOS
    GeminiBarLimit requires Antigravity CLI (`agy`) to be installed and signed in.
  EOS
end
