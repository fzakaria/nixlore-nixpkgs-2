From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lyx: fix cross
Date: Sat, 08 Apr 2023 19:17:08 +0000
Message-ID: <225329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225329
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3 is a nativeBuildInput, not a buildInput

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225329
base-commit: c5b01a1407e14e973b6069dce44180980afd789d
