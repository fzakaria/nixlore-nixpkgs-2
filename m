From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.progressbar2: Fix checkPhase
Date: Sat, 27 Jun 2020 10:40:29 +0000
Message-ID: <91493.c650540475@nixpkgs.nixlore.dev>
In-Reply-To: <91493@nixpkgs.nixlore.dev>
References: <91493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91493#issuecomment-650540475
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` still fails because `truvari` still depends on an older version. See [spiralgenetics/truvari#52](https://github.com/spiralgenetics/truvari/pull/52). Also, `python37Packages.baselines` fails, but because of an unrelated different dependency.

Both packages were failing before already.
