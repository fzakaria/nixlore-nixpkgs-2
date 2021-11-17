From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: fix darwin build
Date: Wed, 17 Nov 2021 08:49:01 +0000
Message-ID: <146352.c971363298@nixpkgs.nixlore.dev>
In-Reply-To: <146352@nixpkgs.nixlore.dev>
References: <146352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146352#issuecomment-971363298
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146352` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- zoneminder

  1 package failed to build:

- diesel-cli

  7 packages built:

- lua51Packages.luadbi-mysql
- luaPackages.luadbi-mysql (lua52Packages.luadbi-mysql)
- lua53Packages.luadbi-mysql
- luajitPackages.luadbi-mysql
- mariadb
- perl532Packages.MySQLDiff
- perl534Packages.MySQLDiff
