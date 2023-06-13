From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb.client: fix build
Date: Tue, 13 Jun 2023 17:00:04 +0000
Message-ID: <237572.c1589697442@nixpkgs.nixlore.dev>
In-Reply-To: <237572@nixpkgs.nixlore.dev>
References: <237572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237572#issuecomment-1589697442
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 237572` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- lua54Packages.luadbi-mysql
- zoneminder

  8 packages built:

- lua51Packages.luadbi-mysql
- luaPackages.luadbi-mysql (lua52Packages.luadbi-mysql)
- lua53Packages.luadbi-mysql
- luajitPackages.luadbi-mysql
- perl534Packages.MySQLDiff
- perl534Packages.MySQLDiff.devdoc
- perl536Packages.MySQLDiff
- perl536Packages.MySQLDiff.devdoc
