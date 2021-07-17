From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] putty: 0.74 -> 0.75
Date: Sat, 17 Jul 2021 15:23:33 +0000
Message-ID: <130455.c881914461@nixpkgs.nixlore.dev>
In-Reply-To: <130455@nixpkgs.nixlore.dev>
References: <130455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130455#issuecomment-881914461
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 there is a patch but it's quite extensive https://git.tartarus.org/?p=simon/putty.git;a=commitdiff;h=1dc5659aa62848f0aeb5de7bd3839fecc7debefa;hp=746d87fc6f3c98605877415a69dd0c4692b754c6 so this bump is probably a better bet all in all. (although FWIW it's quite a well separated commit)
