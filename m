From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: implement PEP 668
Date: Mon, 01 May 2023 15:48:59 +0000
Message-ID: <229166.rc1181672345@nixpkgs.nixlore.dev>
In-Reply-To: <229166.patch.398d374346c1@nixpkgs.nixlore.dev>
References: <229166@nixpkgs.nixlore.dev> <229166.patch.398d374346c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229166#discussion_r1181672345
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -24,6 +24,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - KDE Plasma has been updated to v5.27, see [the release notes](https://kde.org/announcements/plasma/5/5.27.0/) for what is changed.
>  
> +- Python implements PEP 668, providing better feedback to users that try to run `pip install` system-wide.

```suggestion
- Python implements [PEP 668](https://peps.python.org/pep-0668/), providing better feedback to users that try to run `pip install` system-wide.
```
