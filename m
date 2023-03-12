From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dxvk: fix DLL override setup
Date: Sun, 12 Mar 2023 18:18:24 +0000
Message-ID: <220824.rc1133301187@nixpkgs.nixlore.dev>
In-Reply-To: <220824.rc1133266784@nixpkgs.nixlore.dev>
References: <220824@nixpkgs.nixlore.dev> <220824.rc1133266784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220824#discussion_r1133301187
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/setup_dxvk.sh b/pkgs/misc/dxvk/setup_dxvk.sh
> @@ -261,5 +261,5 @@ done

Your fix for this is so elegant! I hadn't thought of that, really nice!

([commit](https://github.com/NixOS/nixpkgs/pull/220824/commits/f67a9f0e27948fd2f16e5027c401fee80b1fef64))
