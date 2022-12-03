From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: fix test expecting mbedtls 2.28.0
Date: Sat, 03 Dec 2022 16:58:13 +0000
Message-ID: <204283.c1336197999@nixpkgs.nixlore.dev>
In-Reply-To: <204283@nixpkgs.nixlore.dev>
References: <204283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204283#issuecomment-1336197999
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 22.05 the backport is not needed because the failing test did not exist but #204304 is still needed for 22.11.
