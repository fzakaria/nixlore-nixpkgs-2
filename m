From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Wed, 21 Dec 2022 00:22:32 +0000
Message-ID: <206951.rc1053867212@nixpkgs.nixlore.dev>
In-Reply-To: <206951.patch.edd1cbf5d4d3@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev> <206951.patch.edd1cbf5d4d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#discussion_r1053867212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/keys/ssh_host_ed25519_key b/nixos/modules/profiles/keys/ssh_host_ed25519_key
> @@ -0,0 +1,7 @@
> +-----BEGIN OPENSSH PRIVATE KEY-----
> +b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
> +QyNTUxOQAAACCQVnMW/wZWqrdWrjrRPhfEFFq1KLYguagSflLhFnVQmwAAAJASuMMnErjD
> +JwAAAAtzc2gtZWQyNTUxOQAAACCQVnMW/wZWqrdWrjrRPhfEFFq1KLYguagSflLhFnVQmw
> +AAAEDIN2VWFyggtoSPXcAFy8dtG1uAig8sCuyE21eMDt2GgJBWcxb/Blaqt1auOtE+F8QU
> +WrUotiC5qBJ+UuEWdVCbAAAACnJvb3RAbml4b3MBAgM=
> +-----END OPENSSH PRIVATE KEY-----

I am not in favor of hardcoding a private key. What alternatives do we have?
