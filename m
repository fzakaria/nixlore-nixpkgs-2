From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.2.18 -> 1.2.21
Date: Thu, 29 Apr 2021 04:41:05 +0000
Message-ID: <120995.c828934797@nixpkgs.nixlore.dev>
In-Reply-To: <120995@nixpkgs.nixlore.dev>
References: <120995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120995#issuecomment-828934797
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120995` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- postgresql11Packages.tds_fdw
- postgresqlPackages.tds_fdw

  2 packages failed to build:

- pgloader
- sqsh

  10 packages built:

- check-mssql-health
- freetds
- perl530Packages.DBDsybase
- perl532Packages.DBDsybase
- php73Extensions.pdo_dblib
- php74Extensions.pdo_dblib
- php80Extensions.pdo_dblib
- rubyPackages.tiny_tds (rubyPackages_2_6.tiny_tds)
- rubyPackages_2_7.tiny_tds
- rubyPackages_3_0.tiny_tds
