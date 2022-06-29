From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable HTTP 3 protocol by default
Date: Wed, 29 Jun 2022 17:20:35 +0000
Message-ID: <179579.rc910222146@nixpkgs.nixlore.dev>
In-Reply-To: <179579@nixpkgs.nixlore.dev>
References: <179579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179579#discussion_r910222146
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -44,6 +44,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>    Alternatively, you can remove the `hostPlatform` line and use NixOS like you
>    would in NixOS 22.05 and earlier.
>  
> +- Curl is now build with the HTTP 3 protocol enabled by default.

```suggestion
- Curl is now built with the HTTP 3 protocol enabled by default.
```
