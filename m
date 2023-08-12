From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/install-tools: Add manpages to packages instead of seperating them
Date: Sat, 12 Aug 2023 13:37:55 +0000
Message-ID: <248701.rc1292304652@nixpkgs.nixlore.dev>
In-Reply-To: <248701.patch.924a07dc227b@nixpkgs.nixlore.dev>
References: <248701@nixpkgs.nixlore.dev> <248701.patch.924a07dc227b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248701#discussion_r1292304652
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-install-tools/default.nix b/pkgs/tools/nix/nixos-install-tools/default.nix
> @@ -21,7 +21,7 @@ in
>        nixos-install nixos-generate-config nixos-enter;
>  
>      # Required for --help.

```suggestion
```

This comment isn't accurate or helpful anymore.
