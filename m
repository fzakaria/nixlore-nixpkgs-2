From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: backport bcache checksum patches
Date: Fri, 09 Jun 2023 08:21:08 +0000
Message-ID: <235815.c1584170183@nixpkgs.nixlore.dev>
In-Reply-To: <235815@nixpkgs.nixlore.dev>
References: <235815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235815#issuecomment-1584170183
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that these patches work. They allow one of my servers to boot again, after the recent util-linux upgrade broke it.
