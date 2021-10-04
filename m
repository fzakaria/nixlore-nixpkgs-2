From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/multipath: add module for multipath-tools package
Date: Mon, 04 Oct 2021 13:53:31 +0000
Message-ID: <139833.rc721387370@nixpkgs.nixlore.dev>
In-Reply-To: <139833@nixpkgs.nixlore.dev>
References: <139833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139833#discussion_r721387370
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/multipath-tools/stage1.patch b/pkgs/os-specific/linux/multipath-tools/stage1.patch
> @@ -0,0 +1,60 @@
> +diff --git a/multipathd/main.c b/multipathd/main.c

Attempted to upstream in https://github.com/opensvc/multipath-tools/pull/17
