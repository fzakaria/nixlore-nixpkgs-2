From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing last type in type signature
Date: Tue, 22 Sep 2020 22:21:15 +0000
Message-ID: <98531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98531
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how polymorphic functions are annotated in nix, but [lib.attrset.attrByPath](https://nixos.org/manual/nixpkgs/stable/#sec-functions-library-attrset) is missing it's final type.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98531
