From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.14.0 -> 1.14.1
Date: Sun, 19 Mar 2023 22:55:46 +0000
Message-ID: <220944.c1475425256@nixpkgs.nixlore.dev>
In-Reply-To: <220944@nixpkgs.nixlore.dev>
References: <220944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220944#issuecomment-1475425256
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`1.14.1` crashes for mew frequently on refresh. I think I am seeing the instance of https://github.com/lwindolf/liferea/issues/1212. Rolling back to `1.14.0` locally fixes the crash for me.
