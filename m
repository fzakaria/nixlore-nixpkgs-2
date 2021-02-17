From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.talloc does't build anymore
Date: Wed, 17 Feb 2021 11:11:20 +0000
Message-ID: <106953.c780483833@nixpkgs.nixlore.dev>
In-Reply-To: <106953@nixpkgs.nixlore.dev>
References: <106953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106953#issuecomment-780483833
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build '<nixpkgs>' -A pkgs.pkgsCross.armv7l-hf-multiplatform.talloc` succeeds for me now as well. let's close (but feel free to re-open if there's anything left to fix)
