class Researchbuddy < Formula
  desc "Concurrent Rust deep-research CLI with multi-lane search and cited synthesis"
  homepage "https://github.com/willemave/researchbuddy"
  url "https://github.com/willemave/researchbuddy/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "818cacd36765ea2d3b9da71b68548e99d6edef50d85a28f55c25600127e5f366"

  depends_on "cmake" => :build
  depends_on "rust" => :build
  depends_on "ffmpeg"

  def install
    system "cargo", "install", *std_cargo_args
    pkgshare.install "skills"
    pkgshare.install "docs"
  end

  def caveats
    <<~EOS
      Runtime setup:
        - Install and authenticate codex (`codex login`) or set AGENT_EXEC_PATH=claude
        - Run `researchbuddy setup` to choose Exa, Tavily, or Firecrawl (all have monthly $0 free tiers, no card)
        - ResearchBuddy also auto-loads search keys from ~/.hermes/.env and ~/.openclaw/openclaw.json
        - Run `researchbuddy doctor` before first use
        - Start a run with an explicit domain:
            researchbuddy start "<prompt>" --domain <services|product|dining|tech|science|business|general> --json

      Bundled research skill:
        #{opt_pkgshare}/skills/research
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/researchbuddy --version")
    assert_match "ResearchBuddy", shell_output("#{bin}/researchbuddy --help")
    assert_match "--provider", shell_output("#{bin}/researchbuddy setup --help")
    assert_match "--x ", shell_output("#{bin}/researchbuddy start --help")
    assert_path_exists pkgshare/"skills/research/SKILL.md"
    ENV["RESEARCHBUDDY_HOME"] = testpath/".researchbuddy"
    assert_equal "[]", shell_output("#{bin}/researchbuddy list --json").strip
  end
end
