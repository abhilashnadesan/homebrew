class Myapp < Formula
  desc "A short description of your Java app"
  homepage "https://github.com/abhilashnadesan/homebrew"
  url "https://github.com/abhilashnadesan/homebrew/releases/download/v1.0.0/myapp-1.0.0-jar-with-dependencies.jar"
  sha256 "79d18ef9c030bbcda82de828fdc83d4f09025cff3168e8b5497bb9d46e8505a8"
  version "1.0.0"

  depends_on "openjdk"

  def install
    libexec.install "myapp-1.0.0-jar-with-dependencies.jar"
    (bin/"myapp").write <<~EOS
      #!/bin/bash
      exec java -jar #{libexec}/myapp-1.0.0-jar-with-dependencies.jar "$@"
    EOS
  end

  test do
    system "#{bin}/myapp", "--version"
  end
end

