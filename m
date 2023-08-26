From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetds: 1.3.18 -> 1.3.19
Date: Sat, 26 Aug 2023 19:55:07 +0000
Message-ID: <251608.c1694491065@nixpkgs.nixlore.dev>
In-Reply-To: <251608@nixpkgs.nixlore.dev>
References: <251608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251608#issuecomment-1694491065
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 251608` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- rubyPackages_2_7.tiny_tds

  2 packages failed to build:

- postgresql15JitPackages.tds_fdw
- postgresql15Packages.tds_fdw

  28 packages built:

- check-mssql-health
- freetds
- haskellPackages.odbc
- haskellPackages.odbc.doc
- perl536Packages.DBDsybase
- perl536Packages.DBDsybase.devdoc
- perl538Packages.DBDsybase
- perl538Packages.DBDsybase.devdoc
- pgloader
- php81Extensions.pdo_dblib
- php81Extensions.pdo_dblib.dev
- php82Extensions.pdo_dblib
- php82Extensions.pdo_dblib.dev
- php83Extensions.pdo_dblib
- php83Extensions.pdo_dblib.dev
- postgresql11JitPackages.tds_fdw
- postgresql11Packages.tds_fdw
- postgresql12JitPackages.tds_fdw
- postgresql12Packages.tds_fdw
- postgresql13JitPackages.tds_fdw
- postgresql13Packages.tds_fdw
- postgresqlJitPackages.tds_fdw (postgresql14JitPackages.tds_fdw)
- postgresqlPackages.tds_fdw (postgresql14Packages.tds_fdw)
- rubyPackages.tiny_tds (rubyPackages_3_1.tiny_tds)
- rubyPackages_3_0.tiny_tds
- rubyPackages_3_2.tiny_tds
- rubyPackages_3_3.tiny_tds
- sqsh
