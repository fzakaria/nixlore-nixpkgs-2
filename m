From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysqlcipher3: fix build
Date: Wed, 02 Nov 2022 23:28:38 +0000
Message-ID: <199105.c1301488469@nixpkgs.nixlore.dev>
In-Reply-To: <199105@nixpkgs.nixlore.dev>
References: <199105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199105#issuecomment-1301488469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Cannot nix-instantiate `python3Packages.patator' because:
error: Package ‘oracle-instantclient-19.16.0.0.0’ in /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-1/pkgs/development/libraries/oracle-instantclient/default.nix:137 has an unfree license (‘unfree’), refusing to evaluate.
```
