From: "r3dl3g" <r3dl3g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.14.0 -> 5.0.2
Date: Fri, 22 Oct 2021 14:02:15 +0000
Message-ID: <140693.c949660849@nixpkgs.nixlore.dev>
In-Reply-To: <140693@nixpkgs.nixlore.dev>
References: <140693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140693#issuecomment-949660849
X-GitHub-Login: r3dl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest to apply my very small change #142523 at first, since it produces just the same output as version 4.14.0 plus a new docker plugin, so that we have this for sure in next nixos major release.
And afterwards to work on the more complex patch of Arrturin.
