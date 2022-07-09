From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Sat, 09 Jul 2022 06:26:43 +0000
Message-ID: <178256.c1179489310@nixpkgs.nixlore.dev>
In-Reply-To: <178256@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#issuecomment-1179489310
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds like a pahole bug, was it reported upstream?
> I don't have the resources to reproduce this now but it probably needs some follow up rather than just disabling...

I'm not a kernel specialist, but that's probably involves some kind of mailing list? I'm simply want my systems to be not stuck on 5.10 and since it's disabled on other distributions, it seems that no one cares about this feature on 32-bit kernels.
