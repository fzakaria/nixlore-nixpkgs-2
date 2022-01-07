From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-21.11] varnish: use jemalloc instead of glibc's malloc on linux.
Date: Fri, 07 Jan 2022 17:39:34 +0000
Message-ID: <153878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153878
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-21.11`, triggered by a label in #153853.

* [ ] Before merging, ensure that this backport complies with the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).
  * Even as a non-commiter, if you find that it does not comply, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153878
base-commit: 60dd7bc997b224f6a142c7bf8fe6b74a0c87100f
