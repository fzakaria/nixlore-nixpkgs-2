From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxHook: Avoid propagating sphinx
Date: Mon, 02 Oct 2023 07:18:04 +0000
Message-ID: <258223.c1742511338@nixpkgs.nixlore.dev>
In-Reply-To: <258223@nixpkgs.nixlore.dev>
References: <258223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258223#issuecomment-1742511338
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to know this fixed things for you!

Also, just realized that I was waiting for ofborg to build the packages but it only builds explicit packages, and this is a hook. For now I'll mark this as ready and see if anyone else has any comments.
