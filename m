From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upspin: init at unstable-2023-02-05
Date: Sun, 30 Jul 2023 16:35:57 +0000
Message-ID: <224850.rc1278589859@nixpkgs.nixlore.dev>
In-Reply-To: <224850.patch.33892d261721@nixpkgs.nixlore.dev>
References: <224850@nixpkgs.nixlore.dev> <224850.patch.33892d261721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224850#discussion_r1278589859
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11360,6 +11360,11 @@
>      githubId = 357005;
>      name = "Marco Orovecchia";
>    };
> +  orthros = {

Should be in a separate commit.
