From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Sat, 12 Aug 2023 07:58:46 +0000
Message-ID: <245623.c1675775665@nixpkgs.nixlore.dev>
In-Reply-To: <245623@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#issuecomment-1675775665
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll mark this as ready to review because it's almost done, there's only two relatively minor things left:
- Clean up and add better commenting in [`internal.nix`](https://github.com/tweag/nixpkgs/blob/fileset.toSource/lib/fileset/internal.nix)
- Squash the Git history a bit
