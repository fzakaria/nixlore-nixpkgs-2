From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: remove breaking quotes in configure
Date: Tue, 06 Apr 2021 11:11:11 +0000
Message-ID: <117158.c814035568@nixpkgs.nixlore.dev>
In-Reply-To: <117158@nixpkgs.nixlore.dev>
References: <117158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117158#issuecomment-814035568
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xworld21 Sure, I'm on it. Note that 59ae7ec7f7d70f9ee6a1748d8fae03977d9d16e8 is already in staging, containing the fix so this issue can be closed.
I'll bump to 7.0.11-6 as soon as staging is merged into master, as @dotlambda [suggested to merge IM upgrades into master](https://github.com/NixOS/nixpkgs/pull/118277#issuecomment-812406401) the next time.

Thanks for bringing this upstream!
