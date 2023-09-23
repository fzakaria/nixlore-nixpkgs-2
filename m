From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-23.05] lldpd: 1.0.16 -> 1.0.17
Date: Sat, 23 Sep 2023 18:56:05 +0000
Message-ID: <256948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256948
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-23.05`, triggered by a label in #234356.

* [x] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
  * Even as a non-commiter, if you find that it is not acceptable, leave a comment.
  
  
Includes the fix for CVE-2023-41910.
Changelog: https://github.com/lldpd/lldpd/releases/tag/1.0.17

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256948
base-commit: 7afc7418b73a085596824353e73efe1862b4fe6b
