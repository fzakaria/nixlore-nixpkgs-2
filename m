From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: fix test expecting mbedtls 2.28.0
Date: Sat, 03 Dec 2022 13:33:12 +0000
Message-ID: <204283.c1336161724@nixpkgs.nixlore.dev>
In-Reply-To: <204283@nixpkgs.nixlore.dev>
References: <204283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204283#issuecomment-1336161724
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could also remove the line entirely to avoid a future situation where the version somehow gets reported differently, but this works too.
