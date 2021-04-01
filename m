From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.3 -> 247.6
Date: Thu, 01 Apr 2021 09:52:58 +0000
Message-ID: <118202.rc605525828@nixpkgs.nixlore.dev>
In-Reply-To: <118202.rc605477974@nixpkgs.nixlore.dev>
References: <118202@nixpkgs.nixlore.dev> <118202.rc605477974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118202#discussion_r605525828
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0019-Revert-pkg-config-prefix-is-not-really-configurable-.patch b/pkgs/os-specific/linux/systemd/0019-Revert-pkg-config-prefix-is-not-really-configurable-.patch
> @@ -1,4 +1,4 @@
> -From cd5b1075499b8498d9c700a317ad11a3199c447a Mon Sep 17 00:00:00 2001
> +From ba59e81758c3ae0382ee491181869ae4338a0f22 Mon Sep 17 00:00:00 2001

I just double checked the .pc files. They are still correct.
