From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] update duckdb to 0.9.0
Date: Sun, 01 Oct 2023 12:32:40 +0000
Message-ID: <258203.c1742066971@nixpkgs.nixlore.dev>
In-Reply-To: <258203@nixpkgs.nixlore.dev>
References: <258203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258203#issuecomment-1742066971
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` passes -- not sure why i am not seeing the same failure in the lisp stuff as the other PR
20 packages built:
duckdb mycli mycli.dist python310Packages.duckdb python310Packages.duckdb-engine python310Packages.duckdb-engine.dist python310Packages.duckdb.dist python310Packages.ibis-framework python310Packages.ibis-framework.dist python310Packages.sqlglot python310Packages.sqlglot.dist python311Packages.duckdb python311Packages.duckdb-engine python311Packages.duckdb-engine.dist python311Packages.duckdb.dist python311Packages.ibis-framework python311Packages.ibis-framework.dist python311Packages.sqlglot python311Packages.sqlglot.dist sbclPackages.duckdb
