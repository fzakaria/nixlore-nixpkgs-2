From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kumactl: init at 1.3.1
Date: Sat, 16 Oct 2021 17:56:06 +0000
Message-ID: <141858.rc730293465@nixpkgs.nixlore.dev>
In-Reply-To: <141858.patch.af607eb54752@nixpkgs.nixlore.dev>
References: <141858@nixpkgs.nixlore.dev> <141858.patch.af607eb54752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141858#discussion_r730293465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12868,5 +12868,10 @@
>      github = "mbprtpmnr";
>      githubId = 88109321;
>    };
> -
> +  zbioe = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
