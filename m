From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kratos: 0.7.6-alpha.1 -> 0.8.0-alpha.3
Date: Thu, 25 Nov 2021 11:54:04 +0000
Message-ID: <147132.rc756823990@nixpkgs.nixlore.dev>
In-Reply-To: <147132.rc755586785@nixpkgs.nixlore.dev>
References: <147132@nixpkgs.nixlore.dev> <147132.rc755586785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147132#discussion_r756823990
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -50,6 +50,12 @@ In addition to numerous new and upgraded packages, this release has the followin
>    - This breaks connections to old SSH daemons as ssh-rsa host keys and ssh-rsa public keys that were signed with SHA-1 are disabled by default now
>    - These can be re-enabled, see the [OpenSSH changelog](https://www.openssh.com/txt/release-8.8) for details
>  
> +- ORY Kratos was updated to version 0.8.0-alpha.3

Hmm, I guess so... Is it all I need to do? According to [docs](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes), I need to update the title and change the target branch.
