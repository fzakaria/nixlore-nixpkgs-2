From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-22.11] qemu-vm: ensure we do not overwrite the partition table when EFI is in use
Date: Thu, 01 Dec 2022 14:23:38 +0000
Message-ID: <203933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203933
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-22.11`, triggered by a label in #189935.

* [ ] Before merging, ensure that this backport complies with the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).
  * Even as a non-commiter, if you find that it does not comply, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203933
base-commit: 074059ab30f261bf91d3717bd9337bc0871871fc
