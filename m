From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.extensions.mysqlnd: Fix compression support
Date: Wed, 03 Jun 2020 14:06:59 +0000
Message-ID: <89266.c638221326@nixpkgs.nixlore.dev>
In-Reply-To: <89266@nixpkgs.nixlore.dev>
References: <89266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89266#issuecomment-638221326
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I kept my patch, though, since it works for all versions of PHP, not only 7.4. I also feel like removing `HAVE_ZLIB` might be the way to go for upstream as well

Upstream agrees, could you try to PR your patch then?
