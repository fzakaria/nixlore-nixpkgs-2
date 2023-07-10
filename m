From: "tbidne" <tbidne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rest-rewrite: fix tests
Date: Mon, 10 Jul 2023 03:53:24 +0000
Message-ID: <240235.c1628081162@nixpkgs.nixlore.dev>
In-Reply-To: <240235@nixpkgs.nixlore.dev>
References: <240235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240235#issuecomment-1628081162
X-GitHub-Login: tbidne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout thanks for that!

Indeed, that test error is actually what I fixed in https://github.com/zgrannan/rest/pull/38. However there is no hackage release for it yet, hence the failure. I will ask for a release and ping you here once it's up.
