From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs manual: python section: comments on attributes section
Date: Mon, 28 Aug 2023 12:39:29 +0000
Message-ID: <251962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251962
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/d6d7259c5c982d6dec2a1a14a2c47cbe7dfa6d98/doc/languages-frameworks/python.section.md?plain=1#L29-L40

- The API listing for pacakge attributes looks incomplete. 7 common attributes. Interpreters have  +80 attributes (not all common)

- Likewise, the package inputs (e.g: `enableOptimizations`) are not documented in the referece (Source `[1]`).

## Sources

- `[1]`: https://github.com/NixOS/nixpkgs/blob/4ecab3273592f27479a583fb6d975d4aba3486fe/pkgs/development/interpreters/python/cpython/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251962
