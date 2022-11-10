From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] udp2raw: init at 20200818.0
Date: Thu, 10 Nov 2022 02:28:33 +0000
Message-ID: <200430.rc1018592665@nixpkgs.nixlore.dev>
In-Reply-To: <200430.r1174996628@nixpkgs.nixlore.dev>
References: <200430@nixpkgs.nixlore.dev> <200430.r1174996628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200430#discussion_r1018592665
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15802,4 +15802,14 @@
>      github = "wuyoli";
>      githubId = 104238274;
>    };
> +  bonus = {

Please split this change into separate commit. Eg with commit message: `maintainers: add bonus`
