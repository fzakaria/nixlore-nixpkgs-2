From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add aarch64-darwin and x86_64-darwin to platforms
Date: Wed, 04 Jan 2023 21:15:59 +0000
Message-ID: <209086.c1371428464@nixpkgs.nixlore.dev>
In-Reply-To: <209086@nixpkgs.nixlore.dev>
References: <209086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209086#issuecomment-1371428464
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess reformatting the files with `nixfmt` (at least for `linux.nix`) is not a good idea, as this would clearly mystify the patch. The maintainer of the package also seem to use `nixpkgs-fmt` instead.
