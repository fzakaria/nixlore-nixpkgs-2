From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] gnucash: 5.1 -> 5.2
Date: Mon, 26 Jun 2023 15:07:44 +0000
Message-ID: <239942.c1607683791@nixpkgs.nixlore.dev>
In-Reply-To: <239942@nixpkgs.nixlore.dev>
References: <239942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239942#issuecomment-1607683791
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this breaks saving compressed files per [this upstream bug](https://bugs.gnucash.org/show_bug.cgi?id=798967#c11). They're set to release 5.3 very soon.
