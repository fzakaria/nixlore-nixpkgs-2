From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests/custom-ca: split
Date: Thu, 28 Apr 2022 08:10:09 +0000
Message-ID: <170746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170746
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Continuation of PR #166386

###### Things done

- [x] Tested
  - `nixosTests.custom-ca.curl`
  - `nixosTests.custom-ca.firefox`
  - `nixosTests.custom-ca.chromium`
  - `nixosTests.custom-ca.qutebrowser`
  - `nixosTests.custom-ca.midori`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc: @chkno

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170746
base-commit: 43057c8b8a7d135238dfe40a8d3aa9d4cbdc3253
