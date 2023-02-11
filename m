From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Sat, 11 Feb 2023 06:07:19 +0000
Message-ID: <215699.rc1103538454@nixpkgs.nixlore.dev>
In-Reply-To: <215699.rc1103394050@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev> <215699.rc1103394050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#discussion_r1103538454
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -97,6 +97,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Calling `makeSetupHook` without passing a `name` argument is deprecated.
>  
> +- Texinfo has been updated to 7.0.2
> +

I thought that a major version change would merit an entry in the release notes. Perusing quickly the texinfo [news](https://git.savannah.gnu.org/cgit/texinfo.git/plain/NEWS) and [ChangeLog](https://git.savannah.gnu.org/cgit/texinfo.git/plain/ChangeLog) I see no obvious mention of breaking changes.

Is there anything in the [news](https://git.savannah.gnu.org/cgit/texinfo.git/plain/NEWS) or [ChangeLog](https://git.savannah.gnu.org/cgit/texinfo.git/plain/ChangeLog) that strikes you as noteworthy for the 2305 release notes, @SuperSandro2000?
