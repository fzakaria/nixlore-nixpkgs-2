From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: init at 5.3.1
Date: Mon, 25 Sep 2023 20:36:11 +0000
Message-ID: <256615.rc1336363318@nixpkgs.nixlore.dev>
In-Reply-To: <256615.r1642948578@nixpkgs.nixlore.dev>
References: <256615@nixpkgs.nixlore.dev> <256615.r1642948578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256615#discussion_r1336363318
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/simplex-chat/simplex-chat-desktop.nix b/pkgs/applications/networking/instant-messengers/simplex-chat/simplex-chat-desktop.nix
> @@ -0,0 +1,46 @@
> +{ lib
> +  , appimageTools
> +  , fetchurl

Nitpick

```suggestion
, appimageTools
, fetchurl
```
