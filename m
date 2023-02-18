From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Sat, 18 Feb 2023 16:45:56 +0000
Message-ID: <202526.rc1111058841@nixpkgs.nixlore.dev>
In-Reply-To: <202526.rc1103895429@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev> <202526.rc1103895429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#discussion_r1111058841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -8,6 +8,9 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
> +- On x86 platforms nixpkgs is now build by default with the `x86_64-v2` microarchitecture level.

```suggestion
- On x86 platforms nixpkgs is now built by default with the `x86_64-v2` microarchitecture level.
```
