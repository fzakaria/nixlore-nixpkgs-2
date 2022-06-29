From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs 2.15 fails to build with kernel 5.18.6
Date: Wed, 29 Jun 2022 10:03:23 +0000
Message-ID: <179551.c1169787167@nixpkgs.nixlore.dev>
In-Reply-To: <179551@nixpkgs.nixlore.dev>
References: <179551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179551#issuecomment-1169787167
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is fixed in https://github.com/openzfs/zfs/pull/13575. Let's hope that the ZFS team will make a new release soon.
