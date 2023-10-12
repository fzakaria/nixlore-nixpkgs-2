From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.12.0 -> 2.12.1
Date: Thu, 12 Oct 2023 23:17:41 +0000
Message-ID: <260626.c1760513780@nixpkgs.nixlore.dev>
In-Reply-To: <260626@nixpkgs.nixlore.dev>
References: <260626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260626#issuecomment-1760513780
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 260626` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- postgresql11JitPackages.timescaledb
- postgresql11JitPackages.timescaledb-apache
- postgresql11Packages.timescaledb
- postgresql11Packages.timescaledb-apache

  8 packages failed to build:

- postgresql12JitPackages.timescaledb
- postgresql12JitPackages.timescaledb-apache
- postgresql12Packages.timescaledb
- postgresql12Packages.timescaledb-apache
- postgresql16JitPackages.timescaledb
- postgresql16JitPackages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache

  12 packages built:

- postgresql13JitPackages.timescaledb
- postgresql13JitPackages.timescaledb-apache
- postgresql13Packages.timescaledb
- postgresql13Packages.timescaledb-apache
- postgresqlJitPackages.timescaledb (postgresql14JitPackages.timescaledb)
- postgresqlJitPackages.timescaledb-apache (postgresql14JitPackages.timescaledb-apache)
- postgresqlPackages.timescaledb (postgresql14Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql14Packages.timescaledb-apache)
- postgresql15JitPackages.timescaledb
- postgresql15JitPackages.timescaledb-apache
- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
