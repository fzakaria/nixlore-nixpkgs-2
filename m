From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rz-ghidra, jsdec: init at 0.6.0; rizin-sigdb: init at unstable-2023-02-13
Date: Thu, 16 Mar 2023 08:31:52 +0000
Message-ID: <220885.rc1138289693@nixpkgs.nixlore.dev>
In-Reply-To: <220885@nixpkgs.nixlore.dev>
References: <220885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220885#discussion_r1138289693
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2587,6 +2587,13 @@
>      githubId = 46527539;
>      name = "ChaosAttractor";
>    };
> +  chayleaf = {

When updating this file to solve the merge conflict notice that we also now have a ci check to ensure the file is kept alphabetical sorted.
