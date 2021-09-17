From: "tomprince" <tomprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide a way to customize the python used for the nixos test-driver.
Date: Fri, 17 Sep 2021 18:54:06 +0000
Message-ID: <138318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138318
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm developing service that is built on top of NixOS, and am writing tests for our nixos configuration using `testing-python.nix`. I'd like to be able add python packages (both local and public), that I can use both from the test script, and from the REPL.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138318
