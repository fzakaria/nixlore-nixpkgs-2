From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-22.05] rt: 5.0.2 -> 5.0.3
Date: Mon, 18 Jul 2022 14:18:26 +0000
Message-ID: <181957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181957
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes CVE-2022-25802, CVE-2022-25803 and CVE-2020-11022 (in rt)

Bot-based backport to `release-22.05`, triggered by a label in #181949.

* [ ] Before merging, ensure that this backport complies with the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).
  * Even as a non-commiter, if you find that it does not comply, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181957
base-commit: 0c46150c9cfd66a4738bf62fc08b137e8a0015f7
