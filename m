From: "Grubben" <Grubben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyan: init at 0.2.0
Date: Sat, 10 Dec 2022 16:16:52 +0000
Message-ID: <202714.rc1045104261@nixpkgs.nixlore.dev>
In-Reply-To: <202714.rc1031906823@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev> <202714.rc1031906823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714#discussion_r1045104261
X-GitHub-Login: Grubben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5269,6 +5269,12 @@
>      githubId = 31556469;
>      name = "Prem Netsuwan";
>    };
> +  Grubben = {

But if I do this, it won't build saying the maintainer doesn't exist
