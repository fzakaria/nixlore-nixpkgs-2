From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.stable: 2.6.1 -> 2.7.0
Date: Sat, 12 Mar 2022 15:27:40 +0000
Message-ID: <163255.c1065902309@nixpkgs.nixlore.dev>
In-Reply-To: <163255@nixpkgs.nixlore.dev>
References: <163255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163255#issuecomment-1065902309
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder: we have `nix_2_3` ... `nix_2_6` but no `nix_2_7` top-level alias (without `nixVersions.` prefix).  Is that intentional?  I assume they're meant to be _deprecated_ aliases so we don't add new ones?
