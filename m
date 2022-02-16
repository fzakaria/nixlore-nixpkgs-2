From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.ipython is failing on x86_64-darwin (master)
Date: Wed, 16 Feb 2022 03:19:52 +0000
Message-ID: <160133.c1041054821@nixpkgs.nixlore.dev>
In-Reply-To: <160133@nixpkgs.nixlore.dev>
References: <160133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160133#issuecomment-1041054821
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the real pbcopy should EVER be called by a nix build.
