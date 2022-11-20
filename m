From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yabridge and yabridgectl 4.0.2 not propagated? (still 3.8.1, out of date)
Date: Sun, 20 Nov 2022 00:56:24 +0000
Message-ID: <201702.c1321003500@nixpkgs.nixlore.dev>
In-Reply-To: <201702@nixpkgs.nixlore.dev>
References: <201702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201702#issuecomment-1321003500
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I was really confused because ``nix search nixpkgs yabridge`` showed 4.0.2, but ``nix-shell -p yabridgectl`` yielded version 3.8.1 _also_. I've heard that this has something to do with legacyPackages or something...

Thanks for all your work packaging this.  Every day I get closer to having a declarative audio production setup, thanks in no small part to you :)
