From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sane: cleanup & new option
Date: Wed, 17 Nov 2021 08:40:41 +0000
Message-ID: <137028.c971357623@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028#issuecomment-971357623
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’d say there is also:
> 
>     * libreoffice (or any other user of sane) shouldn’t need to be rebuilt on sane updates

I generalized that into:
> - Overlays are not an option to avoid affecting other packages.
