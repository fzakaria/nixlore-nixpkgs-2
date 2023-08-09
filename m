From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable KUnit
Date: Wed, 09 Aug 2023 06:58:21 +0000
Message-ID: <247826.c1670777628@nixpkgs.nixlore.dev>
In-Reply-To: <247826@nixpkgs.nixlore.dev>
References: <247826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247826#issuecomment-1670777628
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed from a linux_rpi* specific patch to generic `KUNIT = no` in common-config.nix
