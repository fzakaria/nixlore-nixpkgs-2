From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirakurun: use node 18
Date: Sun, 21 May 2023 14:52:52 +0000
Message-ID: <233092.rc1199780813@nixpkgs.nixlore.dev>
In-Reply-To: <233092.patch.c3346f87c46d@nixpkgs.nixlore.dev>
References: <233092@nixpkgs.nixlore.dev> <233092.patch.c3346f87c46d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233092#discussion_r1199780813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mirakurun/mirakurun.1 b/pkgs/applications/video/mirakurun/mirakurun.1
> @@ -0,0 +1,44 @@
> +.Dd $Mdocdate$

We normally don't write man pages but use the nixos manual instead
