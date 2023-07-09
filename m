From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clearly differentiate between trivial builders
Date: Sun, 09 Jul 2023 17:11:46 +0000
Message-ID: <251038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251038
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Trivial Builders" section of the Nixpkgs manual is relatively sparse, to the point that the explanations and examples for `writeScriptBin` and `writeShellScriptBin` are identical (see [here](https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeText)). At the bare minimum, these two functions should be clearly differentiated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251038
