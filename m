From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] github/workflows/editorconfig: add check for nixpkgs-fmt
Date: Sun, 02 May 2021 13:08:14 +0000
Message-ID: <121508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121508
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**DO NOT MERGE**

This should be held off until nixpkgs has been globally formatted with nixpkgs-fmt (#121490)

Adds a check for nixpkgs-fmt, which seems destined to become the new game in town when it comes to formatting nixpkgs.

Example PRs on my own fork:

* Failing editorconfig: https://github.com/Synthetica9/nixpkgs/pull/6
* Failing nixpkgs-fmt: https://github.com/Synthetica9/nixpkgs/pull/7
* Passing both: https://github.com/Synthetica9/nixpkgs/pull/8

cc @domenkozar 

Related: #120832 #121490 #121379

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121508
base-commit: e26c6b55ae03b2681739a95bf531c39b395d431e
