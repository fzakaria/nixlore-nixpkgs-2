From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[20.09] keepassxc: 2.6.3 -> 2.6.4"
Date: Sun, 21 Feb 2021 02:24:04 +0000
Message-ID: <113861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113861
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#111656

since it breaks build on darwin, that change seem not to be a good idea

that update is not super critical

sorry for merging too quickly

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113861
base-commit: 55ad64eeaea9f79d8d855592123368cdf5ed3717
