From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-06-01 (was: python3: 3.9 -> 3.10)
Date: Wed, 08 Jun 2022 10:44:40 +0000
Message-ID: <175805.c1149756187@nixpkgs.nixlore.dev>
In-Reply-To: <175805@nixpkgs.nixlore.dev>
References: <175805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175805#issuecomment-1149756187
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I disabled the `thrift` tests which fail on Python 3.10. The upstream repo contains hints that at least partially the tests were migrated to Python 3.10.
