From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-21.11] dockerTools.buildImage: Fix incorrect layer unpack order before executing runAsRoot script
Date: Sat, 18 Dec 2021 10:08:19 +0000
Message-ID: <151172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151172
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-21.11`, triggered by a label in #151150.

* [ ] Before merging, ensure that this backport complies with the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).
  * Even as a non-commiter, if you find that it does not comply, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151172
base-commit: 842f42399c711de0732e6d43459ce065bb1b37a5
