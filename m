From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: make it compatible again with 6.2.8 and potentially 6.3
Date: Mon, 27 Mar 2023 12:25:30 +0000
Message-ID: <222946.c1485046623@nixpkgs.nixlore.dev>
In-Reply-To: <222946@nixpkgs.nixlore.dev>
References: <222946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222946#issuecomment-1485046623
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I gave it a go along with my version bump merge request for zfsUnstable. I backed out that bump and rebuilt before going to supper. When I return shortly, I'll check if for some mysterious reason that was the cause. -- toastal ไข่ดาว | https://toast.al PGP: 7944 74b7 d236 dab9 c9ef e7f9 5cce 6f14 66d4 7c9e
> 
> I am adding a NixOS test with sd-stage 1 for ZFS unstable.

It is passing on my side, pushed it.
