From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add outputs/ and source/
Date: Sat, 20 Nov 2021 19:39:21 +0000
Message-ID: <146410.rc753707107@nixpkgs.nixlore.dev>
In-Reply-To: <146410.patch.b3b25bf6020c@nixpkgs.nixlore.dev>
References: <146410@nixpkgs.nixlore.dev> <146410.patch.b3b25bf6020c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146410#discussion_r753707107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -3,8 +3,10 @@
>  .*.swp
>  .*.swo
>  .idea/
> +outputs/

Do these directories only exist in the top level directory?
