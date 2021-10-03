From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.obspy: init at 1.2.2
Date: Sun, 03 Oct 2021 00:14:15 +0000
Message-ID: <140233.rc720745683@nixpkgs.nixlore.dev>
In-Reply-To: <140233.patch.f017f6926e9e@nixpkgs.nixlore.dev>
References: <140233@nixpkgs.nixlore.dev> <140233.patch.f017f6926e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140233#discussion_r720745683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12602,5 +12602,15 @@
>      github = "mbprtpmnr";
>      githubId = 88109321;
>    };
> +  ametrine = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
