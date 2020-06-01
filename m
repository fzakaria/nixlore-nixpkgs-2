From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qv2ray: Init at 2.6.3
Date: Mon, 01 Jun 2020 22:43:30 +0000
Message-ID: <89322.rc433528005@nixpkgs.nixlore.dev>
In-Reply-To: <89322.patch.ca03063a0b01@nixpkgs.nixlore.dev>
References: <89322@nixpkgs.nixlore.dev> <89322.patch.ca03063a0b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89322#discussion_r433528005
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6178,6 +6178,18 @@
>      githubId = 138074;
>      name = "Pedro Pombeiro";
>    };
> +  poscat = {

This should be in a seperate commit. Speaking of commits, the others should be squashed
