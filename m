From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] RFC: nixos/release: Make aarch64-linux a supported system again
Date: Fri, 30 Sep 2022 03:51:34 +0000
Message-ID: <193600.c1263070722@nixpkgs.nixlore.dev>
In-Reply-To: <193600@nixpkgs.nixlore.dev>
References: <193600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193600#issuecomment-1263070722
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should unify this with stable releases.  There we have limited support in the main jobset+channel and an additional aarch64-linux jobset+channel.  I'm not saying it needs to be that way, but I can't see why handle stable and unstable differently.
