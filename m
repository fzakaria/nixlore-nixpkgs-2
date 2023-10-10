From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: 2.3.0 -> 2.4.0
Date: Tue, 10 Oct 2023 12:53:52 +0000
Message-ID: <260188.rc1352462798@nixpkgs.nixlore.dev>
In-Reply-To: <260188.patch.941f6d20fff4@nixpkgs.nixlore.dev>
References: <260188@nixpkgs.nixlore.dev> <260188.patch.941f6d20fff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260188#discussion_r1352462798
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -5,22 +5,22 @@
>  , nix
>  , enableFlakes ? null # deprecated

Yes. Let's drop it:

```suggestion
```
