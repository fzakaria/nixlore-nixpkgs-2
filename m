From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.h3: 3.7.0 -> 3.7.1
Date: Thu, 04 Feb 2021 23:54:38 +0000
Message-ID: <111968.c773680945@nixpkgs.nixlore.dev>
In-Reply-To: <111968@nixpkgs.nixlore.dev>
References: <111968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111968#issuecomment-773680945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111968` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and are new build failures:

- python37Packages.h3: log https://termbin.com/slhf <https://termbin.com/slhf>
- python38Packages.h3: log https://termbin.com/ukjb <https://termbin.com/ukjb>
- python39Packages.h3: log https://termbin.com/t211 <https://termbin.com/t211>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.h3:

A typo in pythonImportsCheck got detected.

python38Packages.h3:

A typo in pythonImportsCheck got detected.

python39Packages.h3:

A typo in pythonImportsCheck got detected.
