From: "meierw" <meierw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.49.0 -> 3.50.2
Date: Wed, 04 Jan 2023 10:13:41 +0000
Message-ID: <208883.c1370731357@nixpkgs.nixlore.dev>
In-Reply-To: <208883@nixpkgs.nixlore.dev>
References: <208883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208883#issuecomment-1370731357
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build python3Packages.pulumi
> 
> point_up fails for me on x86_64 linux.
> 
> Please do a `nixpkgs-review` to check _all_ packages that are affected somehow by pulumi.

Ah. Indeed there seem to be some issues there.

Apologies. Developing for nixpkgs is still a new practice to me. Was not aware of `nixpkgs-review`.

I'll try to look into that when I have time, but with the new year work starting now, that will probably be tight. Will try not to abandon this, if I can help it.
