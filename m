From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-23.05] routinator: 0.12.1 -> 0.12.2
Date: Sat, 23 Sep 2023 19:01:39 +0000
Message-ID: <256951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256951
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-23.05`, triggered by a label in #254955.

* [x] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
  * Even as a non-commiter, if you find that it is not acceptable, leave a comment.
  
This upgrades includes the fixes for CVE-2023-39915 and CVE-2023-39916.


https://nlnetlabs.nl/downloads/routinator/CVE-2023-39915.txt
https://nlnetlabs.nl/downloads/routinator/CVE-2023-39916.txt

Changelog: https://github.com/NLnetLabs/routinator/releases/tag/v0.12.2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256951
base-commit: 7afc7418b73a085596824353e73efe1862b4fe6b
