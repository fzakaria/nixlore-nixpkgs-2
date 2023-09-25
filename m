From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unbound: 1.17.1 -> 1.18.0
Date: Mon, 25 Sep 2023 16:51:09 +0000
Message-ID: <252325.c1734126008@nixpkgs.nixlore.dev>
In-Reply-To: <252325@nixpkgs.nixlore.dev>
References: <252325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252325#issuecomment-1734126008
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to recompile my little server with the staging code overlaying `unbound`. After waiting a Gentoo amount of time to rebuild the system, this did in fact cure the issue & now my XMPP server can reconnect with the internet.
