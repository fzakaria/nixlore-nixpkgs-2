From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk-gce: install fails on python38 not supported by numpy
Date: Sat, 09 Sep 2023 03:58:27 +0000
Message-ID: <252234.c1712405666@nixpkgs.nixlore.dev>
In-Reply-To: <252234@nixpkgs.nixlore.dev>
References: <252234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252234#issuecomment-1712405666
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like https://github.com/NixOS/nixpkgs/pull/135505 pinned the python version, but we no longer need to do that.
