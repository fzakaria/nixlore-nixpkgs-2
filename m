From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Fri, 07 May 2021 19:09:56 +0000
Message-ID: <121839.r654792436@nixpkgs.nixlore.dev>
In-Reply-To: <121839@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#pullrequestreview-654792436
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not sure I'm a 100% happy with the nix expression, but we can always adjust the script later — for now it seems to do its job reliably.

Merging this should be a priority since the config format is kinda integral to our workflow and sees a lot of changes.

Also we shouldn't forget to update the documentation…

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
