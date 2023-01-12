From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iputils: 20211215 -> 20221126
Date: Thu, 12 Jan 2023 23:18:42 +0000
Message-ID: <209264.rc1068762887@nixpkgs.nixlore.dev>
In-Reply-To: <209264.patch.d4c1e368e1ee@nixpkgs.nixlore.dev>
References: <209264@nixpkgs.nixlore.dev> <209264.patch.d4c1e368e1ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209264#discussion_r1068762887
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -10,6 +10,11 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Cinnamon has been updated to 5.6, see [the pull request](https://github.com/NixOS/nixpkgs/pull/201328#issue-1449910204) for what is changed.
>  
> +- The iputils package, which is installed by default, no longer provides the

I think this is more of a thing for "backwards incompatibilities" than "highlights"?
