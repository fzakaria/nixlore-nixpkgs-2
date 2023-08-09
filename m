From: "lurch" <lurch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Wed, 09 Aug 2023 06:52:47 +0000
Message-ID: <179713.c1670771330@nixpkgs.nixlore.dev>
In-Reply-To: <179713@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#issuecomment-1670771330
X-GitHub-Login: lurch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so we will have to patch the makefile

Yes, or just use `SKIP_SUBMODULE=1 ./bootstrap` instead of `./bootstrap` as I showed above :slightly_smiling_face:
