From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build any nodePackages_latest package: ENOTCACHED
Date: Wed, 28 Sep 2022 14:19:18 +0000
Message-ID: <132456.c1260987182@nixpkgs.nixlore.dev>
In-Reply-To: <132456@nixpkgs.nixlore.dev>
References: <132456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132456#issuecomment-1260987182
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by #193337 and `nodePackages.svgo` seems to work with `nodejs-18_x` on my system now
