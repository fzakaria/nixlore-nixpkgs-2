From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create patched versions of python packaging tools to avoid version checks
Date: Thu, 10 Feb 2022 05:42:08 +0000
Message-ID: <158892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Versioning within python is usually a determinate to us. Should we just modify the main packaging packages to allow for a `--skip-version-check` option?

cc @FRidh @mweinelt @fabaff @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158892
