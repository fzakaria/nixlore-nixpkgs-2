From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs patches no longer apply on linuxPackages_latest (6.1.6+)
Date: Fri, 03 Feb 2023 08:45:51 +0000
Message-ID: <212086.c1415371368@nixpkgs.nixlore.dev>
In-Reply-To: <212086@nixpkgs.nixlore.dev>
References: <212086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212086#issuecomment-1415371368
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I think I got it. We could use Kent's tree and put it behind the insecure flag, just like Python 2.
