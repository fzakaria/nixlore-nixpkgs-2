From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_pnpm_8.5.1_=E2=86=92_8.6.x?=
Date: Thu, 10 Aug 2023 14:37:21 +0000
Message-ID: <248366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248366
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: `nodePackages_latest.pnpm` or `nodePackages.pnpm`
- Latest released version: 8.6.12
- Current version on the unstable channel: 8.6.11
- Current version on the stable/release channel: 8.5.1
- [x ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@happysalada 
@dotlambda 

Personal note: Having both `nodePackages_latest.pnpm` or `nodePackages.pnpm` doesn't make any sense in either of the branches, if they're both pointing to the same version (both are 8.5.1 in release and 8.6.11 in unstable branch).

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248366
