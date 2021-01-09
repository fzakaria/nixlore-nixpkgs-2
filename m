From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codeowners: Add myself to autoPatchelfHook
Date: Sat, 09 Jan 2021 09:25:21 +0000
Message-ID: <108839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108839
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really hate the very concept of this file (the reason being that I think "owner" implies some form of BDFL rather than just being
notified), but since there were [recent](https://github.com/NixOS/nixpkgs/pull/101142) [changes](https://github.com/NixOS/nixpkgs/pull/106830) in `auto-patchelf.sh` which I missed it's probably a good idea to add myself there solely for being notified, because ofborg can't seem to infer maintainer information here.

To make indentation consistent with all the other entries in the codeowners file, I also re-indented the other entries in the "Nixpkgs
Internals" block.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108839
base-commit: 81b0104d8512c7a4dfda701aaa613e4db064752a
