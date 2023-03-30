From: "csjab" <csjab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: check-json5
Date: Thu, 30 Mar 2023 17:32:23 +0000
Message-ID: <223936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223936
X-GitHub-Login: csjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Checks json files for syntax parsable as json5 (with comments).

Note: The already-packaged https://search.nixos.org/packages?channel=unstable&show=python311Packages.pre-commit-hooks includes a "check-json" pre-commit hook, but that doesn't work with .json files that include comments (often used with VS Code). This package fills this gap.

**Metadata**

* homepage URL: https://gitlab.com/bmares/check-json5
* source URL: https://gitlab.com/bmares/check-json5
* license: mit
* platforms: anywhere Python runs (unix, linux, darwin, ...)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223936
