From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] MariaDB: 10.9.4, 10.8.6, 10.6.11, 10.5.18 and 10.4.27
Date: Tue, 10 Jan 2023 19:59:33 +0000
Message-ID: <200197.c1377778154@nixpkgs.nixlore.dev>
In-Reply-To: <200197@nixpkgs.nixlore.dev>
References: <200197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200197#issuecomment-1377778154
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 200197` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- lua54Packages.luadbi-mysql
- zoneminder

  13 packages built:

- diesel-cli
- lua51Packages.luadbi-mysql
- luaPackages.luadbi-mysql (lua52Packages.luadbi-mysql)
- lua53Packages.luadbi-mysql
- luajitPackages.luadbi-mysql
- mariadb (mariadb_106)
- mariadb-embedded
- mariadb_104
- mariadb_105
- mariadb_108
- mariadb_109
- perl534Packages.MySQLDiff
- perl536Packages.MySQLDiff
