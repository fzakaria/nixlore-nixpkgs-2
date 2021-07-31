From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.2.21 -> 1.3
Date: Sat, 31 Jul 2021 06:34:26 +0000
Message-ID: <130825.c890300376@nixpkgs.nixlore.dev>
In-Reply-To: <130825@nixpkgs.nixlore.dev>
References: <130825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130825#issuecomment-890300376
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130825` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- perl530Packages.DBDsybase
- postgresql11Packages.tds_fdw
- postgresqlPackages.tds_fdw

  1 package failed to build:

- pgloader

  9 packages built:

- check-mssql-health
- freetds
- perl532Packages.DBDsybase
- php74Extensions.pdo_dblib
- php80Extensions.pdo_dblib
- rubyPackages.tiny_tds (rubyPackages_2_7.tiny_tds)
- rubyPackages_2_6.tiny_tds
- rubyPackages_3_0.tiny_tds
- sqsh
