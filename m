From: "ak-coram" <ak-coram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Mon, 02 Oct 2023 09:35:40 +0000
Message-ID: <257452.c1742697848@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742697848
X-GitHub-Login: ak-coram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review now successfully builds all 22 packages on Linux:

```
22 packages built:
duckdb mycli mycli.dist python310Packages.duckdb python310Packages.duckdb-engine python310Packages.duckdb-engine.dist python310Packages.duckdb.dist python310Packages.ibis-framework python310Packages.ibis-framework.dist python310Packages.sqlglot python310Packages.sqlglot.dist python311Packages.duckdb python311Packages.duckdb-engine python311Packages.duckdb-engine.dist python311Packages.duckdb.dist python311Packages.ibis-framework python311Packages.ibis-framework.dist python311Packages.sqlglot python311Packages.sqlglot.dist sbclPackages.duckdb sbclPackages.frugal-uuid sbclPackages.trivial-clock
```
