From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-22.11] zfs: 2.1.8 -> 2.1.9
Date: Thu, 26 Jan 2023 15:04:51 +0000
Message-ID: <212791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212791
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-22.11`, triggered by a label in #212679.

* [x] Before merging, ensure that this backport complies with the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).
  * Even as a non-commiter, if you find that it does not comply, leave a comment.

Backported due to resolving a bug with native encryption (see the release for more info: https://github.com/openzfs/zfs/releases/tag/zfs-2.1.9).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212791
base-commit: 2285ea4035929730060e0aab34d96440dc89ef98
