From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: prismlauncher
Date: Wed, 03 May 2023 12:18:18 +0000
Message-ID: <229358.c1532925814@nixpkgs.nixlore.dev>
In-Reply-To: <229358@nixpkgs.nixlore.dev>
References: <229358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229358#issuecomment-1532925814
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MaxHearnden #229528 has been merged, but do you think you could make a PR to master to have prismlauncher use its own overriden meson and another PR to staging to undo that change, so that way prismlauncher is at least fixed in the master branch sooner than a few weeks from now and when staging hits master, it won't have that temp fix anymore?

Thank you again!
