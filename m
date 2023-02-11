From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Sat, 11 Feb 2023 12:43:08 +0000
Message-ID: <215699.rc1103620704@nixpkgs.nixlore.dev>
In-Reply-To: <215699.rc1103394050@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev> <215699.rc1103394050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#discussion_r1103620704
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

The question is whether this is actually backward incompatibile change or would be better placed in the **Other Notable Changes** or possibly even **Highlights** section?
