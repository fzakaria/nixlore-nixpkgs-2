From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] func: init at 1.7.0
Date: Wed, 30 Nov 2022 12:30:19 +0000
Message-ID: <197996.rc1035910070@nixpkgs.nixlore.dev>
In-Reply-To: <197996.patch.984af38f4b0b@nixpkgs.nixlore.dev>
References: <197996@nixpkgs.nixlore.dev> <197996.patch.984af38f4b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197996#discussion_r1035910070
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8787,6 +8787,12 @@
>      githubId = 4141584;
>      name = "Maxime Daniel";
>    };
> +  maxwell-lt = {

Please put this change in a separate commit `maintainers: add maxwell-lt` in this PR.
