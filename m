From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gmic-qt: Use system gmic
Date: Thu, 30 Jun 2022 00:21:24 +0000
Message-ID: <179646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://discuss.pixls.us/t/release-of-gmic-3-1/28221

For some reason, the [gmic tarballs no longer contain CMake](https://github.com/dtschump/gmic/issues/396) files and the Git history is even worse mess than the last time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179646
base-commit: 6724234f2821eafed028c98501edb5a4bfdb9aa3
