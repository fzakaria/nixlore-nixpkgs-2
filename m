From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcrypt: patch to include stdlib.h instead of malloc.h to build on darwin
Date: Thu, 31 Dec 2020 01:39:26 +0000
Message-ID: <108009.c752812398@nixpkgs.nixlore.dev>
In-Reply-To: <108009@nixpkgs.nixlore.dev>
References: <108009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108009#issuecomment-752812398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108009` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- mcrypt

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.
