From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] laminar: pass version to the build system
Date: Sat, 05 Nov 2022 07:29:11 +0000
Message-ID: <199652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199652
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, laminar identifies itself as xx-unversioned both in command
line interface (laminarc --help) and in web interface.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199652
base-commit: 3bacde6273b09a21a8ccfba15586fb165078fb62
