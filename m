From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: use postgres 13 for 21.11
Date: Fri, 23 Jul 2021 05:35:18 +0000
Message-ID: <131018.rc675316861@nixpkgs.nixlore.dev>
In-Reply-To: <131018.rc675168928@nixpkgs.nixlore.dev>
References: <131018@nixpkgs.nixlore.dev> <131018.rc675168928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131018#discussion_r675316861
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -11,6 +11,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `python3` now defaults to Python 3.9, updated from Python 3.8.
>  
> +- Postgresql for NixOS service now defaults to v13.

That's better. I just copied it from the 20.03 release notes.
