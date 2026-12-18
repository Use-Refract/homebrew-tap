class Refract < Formula
  desc "CLI for the Refract LaTeX workspace"
  homepage "https://github.com/Use-Refract/Refract"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Use-Refract/Refract/releases/download/v1.0.0/refract-v1.0.0-darwin-arm64.tar.gz"
      sha256 "05b963dfe0f0462f39f0d547c3ebb077579b28746bee0b667e03357c7c52c60c"
    end
    on_intel do
      url "https://github.com/Use-Refract/Refract/releases/download/v1.0.0/refract-v1.0.0-darwin-amd64.tar.gz"
      sha256 "b7d5e745ec9de5ea931b5d5ae17e393de49924e295e305683ea1affd2ca08ee6"
    end
  end

  def install
    bin.install "refract"
  end

  def caveats
    <<~EOS
      Run `refract login` to sign in with ChatGPT, then upload the credential
      file in your Refract instance under Settings > Assistant.
    EOS
  end

  test do
    assert_match "refract v1.0.0", shell_output("#{bin}/refract version")
    assert_match "refract login", shell_output("#{bin}/refract --help")
    assert_match "-no-browser", shell_output("#{bin}/refract login --help 2>&1")
  end
end
