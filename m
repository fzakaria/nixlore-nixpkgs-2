From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions: remove 'with' and normalize lib usage
Date: Sat, 18 Mar 2023 19:42:24 +0000
Message-ID: <221892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221892
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vscode-extensions: remove 'with' and normalize lib usage

* Remove `with lib;`
  - Reasoning: https://github.com/atorres1985-contrib/nixpkgs/commit/451dfa6d84586b5cb83e6a7254689dff66b4523a

* Normalize lib usage in vscode-extensions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221892
base-commit: 4054db2f358c69b7051568e48076c78453d3f248
