From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_10: switch to baseline cpu target for better compatibility
Date: Sat, 18 Feb 2023 17:22:57 +0000
Message-ID: <215994.c1435721654@nixpkgs.nixlore.dev>
In-Reply-To: <215994@nixpkgs.nixlore.dev>
References: <215994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215994#issuecomment-1435721654
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why not 0.9? I've done it in #216736.
> 
> 
> 
> Because no one said it before.

Said what, that it didn't break on their system?

It should have been done for both in the first place, because it ensures reproducibility. It's likely that our 0.9 build has been irreproducible this entire time... 🙃

We're all good now, at least.
