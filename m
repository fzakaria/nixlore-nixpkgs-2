From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.38.1 -> 2.38.2
Date: Sun, 06 Nov 2022 01:14:20 +0000
Message-ID: <199693.c1304688449@nixpkgs.nixlore.dev>
In-Reply-To: <199693@nixpkgs.nixlore.dev>
References: <199693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199693#issuecomment-1304688449
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't disagree, if I don't have access to my builders this is quite painful on my laptop. But I still don't think that when the vulnerabilities in question are of this sort we should be delaying more than necessary.

Perhaps we need a security channel that prioritizes these updates specifically, outside of a staging cycle, to enable faster rebuilds, while minimizing the delay in getting these to people? However I'm sorry to say I don't have the time to pursue proposing this.
