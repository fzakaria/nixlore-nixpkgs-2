From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dracula-theme: 1.3.0 -> 2.0 and rename ant-dracula to dracula-theme
Date: Tue, 06 Oct 2020 07:51:28 +0000
Message-ID: <99704.rc500073954@nixpkgs.nixlore.dev>
In-Reply-To: <99704.patch.8c5b1946bce7@nixpkgs.nixlore.dev>
References: <99704@nixpkgs.nixlore.dev> <99704.patch.8c5b1946bce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99704#discussion_r500073954
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9088,6 +9088,12 @@
>      githubId = 508305;
>      name = "Jaroslavas Pocepko";
>    };
> +  vonfry = {

Can the change to `maintainer-list.nix` be in a separate commit titled "maintainers: add vonfry"
