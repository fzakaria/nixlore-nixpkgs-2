From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "jdupes: 1.21.0 -> 1.21.1"
Date: Mon, 23 Jan 2023 05:56:30 +0000
Message-ID: <212217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212217
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR reverts the jdupes bump (#212019), as it is causing mesa-related errors on darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212217
base-commit: cc3771fcb5d27cd510619a8865ae197942d44a0d
