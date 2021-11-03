From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea: add m2_home and m2 variable
Date: Wed, 03 Nov 2021 22:30:51 +0000
Message-ID: <141142.c960245224@nixpkgs.nixlore.dev>
In-Reply-To: <141142@nixpkgs.nixlore.dev>
References: <141142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141142#issuecomment-960245224
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if this is applicable to all jetbrains products, then we should probably add this to `jetbrains/common.nix`, as there's already a makeWrapper invocation there

I've just checked on WebStorm, PyCharm and DataGrip and there's no option to set a `Maven home path`.
