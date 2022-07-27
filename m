From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciftilib: init at 1.6.0
Date: Wed, 27 Jul 2022 03:41:33 +0000
Message-ID: <183005.c1196230920@nixpkgs.nixlore.dev>
In-Reply-To: <183005@nixpkgs.nixlore.dev>
References: <183005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183005#issuecomment-1196230920
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smancill I assume this is usual OS X linking weirdness but I've conservatively set `meta.platforms = lib.platforms.linux` for now.
