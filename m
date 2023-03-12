From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dxvk: fix DLL override setup
Date: Sun, 12 Mar 2023 18:22:50 +0000
Message-ID: <220824.rc1133301839@nixpkgs.nixlore.dev>
In-Reply-To: <220824.rc1133266784@nixpkgs.nixlore.dev>
References: <220824@nixpkgs.nixlore.dev> <220824.rc1133266784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220824#discussion_r1133301839
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/setup_dxvk.sh b/pkgs/misc/dxvk/setup_dxvk.sh
> @@ -261,5 +261,5 @@ done

I can't really take credit for that unfortunately, the same construct was used elsewhere in the script. :P
