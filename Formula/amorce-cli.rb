class AmorceCli < Formula
  desc "Your Amorce to-do list, from the terminal"
  homepage "https://github.com/0xS4cha/amorce-cli"
  url "https://github.com/0xS4cha/amorce-cli/releases/download/v0.1.0/amorce-cli-v0.1.0-macos.tar.gz"
  sha256 "ed29dbcfd84d4f59262c8664b6c3a329674bab786a94645994be6ec64e516611"
  license "MIT"

  depends_on :macos

  def install
    bin.install "amorce"
    generate_completions_from_executable(bin/"amorce", "completions")
  end

  def caveats
    <<~EOS
      It needs Amorce 1.7 or later. In the app, turn on Settings > AI > Connect an AI.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/amorce --version")
    (testpath/"amorce-mcp").write <<~SH
      #!/bin/sh
      echo '{"id": 2, "result": {"content": [{"text": "{\\"queue\\": [{\\"id\\": \\"1\\", \\"title\\": \\"Call Zoe\\"}]}"}]}}'
      cat > /dev/null
    SH
    chmod "+x", testpath/"amorce-mcp"
    ENV["AMORCE_MCP"] = testpath/"amorce-mcp"
    assert_match "Call Zoe", shell_output("#{bin}/amorce queue")
  end
end
