# typed: strict
# frozen_string_literal: true

cask "gemini-bar-limit" do
  version "0.1.2"
  sha256 "99bd076d238e8ab27c74ef0fd61f4e0d4478fae76ffc5e309bdd59ce461f26e8"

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
