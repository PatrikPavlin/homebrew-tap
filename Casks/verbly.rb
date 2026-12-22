# Written by scripts/update-homebrew-cask.sh in PatrikPavlin/Verbly. Do not edit by hand.
cask "verbly" do
  version "0.1.0"
  sha256 "01e56b1e9e62c276e4180e5d0cab97edf4ac7b66c57cf801d12ea2048e08f418"

  url "https://github.com/PatrikPavlin/Verbly/releases/download/v#{version}/Verbly-#{version}.zip"
  name "Verbly"
  desc "Free, offline push-to-talk dictation with on-device Whisper"
  homepage "https://github.com/PatrikPavlin/Verbly"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Verbly updates itself (Sparkle), so a plain `brew upgrade` skips it. `brew upgrade --cask verbly` still updates it.
  auto_updates true

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Verbly.app"

  uninstall quit: "com.patrikpavlin.verbly"

  # brew uninstall --zap verbly also removes the settings and the downloaded models.
  zap trash: [
    "~/.cache/huggingface/hub/.locks/models--mlx-community--gemma-3-1b-it-qat-4bit",
    "~/.cache/huggingface/hub/.locks/models--mlx-community--Llama-3.2-3B-Instruct-4bit",
    "~/.cache/huggingface/hub/.metadata/models--mlx-community--gemma-3-1b-it-qat-4bit",
    "~/.cache/huggingface/hub/.metadata/models--mlx-community--Llama-3.2-3B-Instruct-4bit",
    "~/.cache/huggingface/hub/models--mlx-community--gemma-3-1b-it-qat-4bit",
    "~/.cache/huggingface/hub/models--mlx-community--Llama-3.2-3B-Instruct-4bit",
    "~/Library/Application Support/Verbly",
    "~/Library/Caches/com.patrikpavlin.verbly",
    "~/Library/HTTPStorages/com.patrikpavlin.verbly",
    "~/Library/Preferences/com.patrikpavlin.verbly.plist",
  ]

  caveats <<~EOS
    Verbly is free and not notarized by Apple, so macOS blocks its first launch.
    Open Verbly once, then click Open Anyway in
      System Settings > Privacy & Security
    You do this once: brew upgrade keeps the approval, because every release is
    signed with the same certificate. Then allow the microphone, Accessibility
    and Input Monitoring: https://github.com/PatrikPavlin/Verbly#first-launch
  EOS
end
