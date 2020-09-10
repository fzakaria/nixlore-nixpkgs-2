From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pytorch: update to use passthru's for checks
Date: Thu, 10 Sep 2020 19:26:57 +0000
Message-ID: <97698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97698
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the checks a little easier to understand - we can just
check it in the passthru. Also increase major check for cuda 11.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97698
base-commit: 303078d9ca62cf34a746a4f7d220063847856ee0
